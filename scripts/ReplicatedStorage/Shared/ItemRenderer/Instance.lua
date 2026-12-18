-- Decompiled with Potassium's decompiler.

local Vars = require(script.Parent.Vars);
local StateMachine = require(script.Parent.StateMachine);
local Animations = require(script.Parent.Animations);
local Particles = require(script.Parent.Particles);
local Actions = require(script.Parent.Actions);
local ItemVisualEffects = require(script.Parent.Parent.ItemVisualEffects);
local TileConfig = require(script.Parent.Parent.TileConfig);
local v1 = nil;
local u2;

if game:GetService("RunService"):IsClient() then
    local v3;
    v3, u2 = pcall(require, script.Parent.Parent.TileIndex);

    if not v3 then
        u2 = v1;
    end;
else
    u2 = v1;
end;

local u4 = TileConfig.TILE_SIZE_Y / 32;
local NONE = TileConfig.CollisionType.NONE;
local v5 = {};
local u6 = {
    {
        hook = "RenderBehind",
        z = 4,
        behind = true,
        anchor = "behind",
        slot = nil
    },
    {
        hook = "RenderAura",
        z = 5,
        behind = true,
        anchor = "center",
        slot = nil
    },
    {
        hook = "RenderBackpack",
        z = 11,
        behind = true,
        anchor = "feet",
        slot = "Back"
    },
    {
        hook = "RenderBackHand",
        z = 20,
        behind = false,
        anchor = "backArmCell",
        slot = nil
    },
    {
        hook = "RenderBackArm",
        z = 21,
        behind = false,
        anchor = "backArm",
        slot = nil
    },
    {
        hook = "RenderBackHandItem",
        z = 22,
        behind = false,
        anchor = "backHand",
        slot = "Hand"
    },
    {
        hook = "RenderChestBackItem",
        z = 23,
        behind = false,
        anchor = "feet",
        slot = "Chest"
    },
    {
        hook = "RenderBackHair",
        z = 24,
        behind = false,
        anchor = "feet",
        slot = nil
    },
    {
        hook = "RenderBackHat",
        z = 24,
        behind = false,
        anchor = "feet",
        slot = nil
    },
    {
        hook = "RenderPants",
        z = 28,
        behind = false,
        anchor = "feet",
        slot = "Pants"
    },
    {
        hook = "RenderShoes",
        z = 29,
        behind = false,
        anchor = "feet",
        slot = "Feet"
    },
    {
        hook = "RenderShirt",
        z = 30,
        behind = false,
        anchor = "feet",
        slot = "Shirt"
    },
    {
        hook = "RenderFrontpack",
        z = 31,
        behind = false,
        anchor = "feet",
        slot = "Back"
    },
    {
        hook = "RenderChestItem",
        z = 37,
        behind = false,
        anchor = "feet",
        slot = "Chest"
    },
    {
        hook = "RenderFaceItem",
        z = 43,
        behind = false,
        anchor = "feet",
        slot = "FaceItem"
    },
    {
        hook = "RenderHair",
        z = 44,
        behind = false,
        anchor = "feet",
        slot = "Hair"
    },
    {
        hook = "RenderHat",
        z = 46,
        behind = false,
        anchor = "feet",
        slot = "Hat"
    },
    {
        hook = "RenderHand",
        z = 50,
        behind = false,
        anchor = "frontArmCell",
        slot = nil
    },
    {
        hook = "RenderFrontArm",
        z = 51,
        behind = false,
        anchor = "frontArm",
        slot = nil
    },
    {
        hook = "RenderHandItem",
        z = 52,
        behind = false,
        anchor = "frontHand",
        slot = "Hand"
    },
    {
        hook = "RenderInFront",
        z = 64,
        behind = false,
        anchor = "feet",
        slot = nil
    },
    {
        hook = "RenderTransform",
        z = 65,
        behind = false,
        anchor = "feet",
        slot = nil
    },
    {
        hook = "RenderPet",
        z = 66,
        behind = false,
        anchor = "center",
        slot = nil
    }
};
local u7 = {
    RenderHat = true,
    RenderBackHat = true,
    RenderHair = true,
    RenderBackHair = true,
    RenderFaceItem = true
};
local u8 = { "Back", "Feet", "Pants", "Shirt", "Chest", "FaceItem", "Hair", "Hat", "Hand", "Ances" };

local function emptyOptions() -- Line: 131
    return {
        hideAvatar = false,
        hideAvatarOnDeath = false,
        userNameOffset = 0,
        shoesHidesBodyLegs = false,
        clothingOffsetFromShoes = 0,
        hidePants = false,
        renderBackArmBuild = nil,
        disableWalkAnimation = false,
        shouldHover = false,
        renderFrontArmInTheFront = false,
        renderBackArmInTheFront = false,
        renderBackArmAfterItem = false,
        hasXmlPunch = false,
        hideSlots = {}
    };
end;

function v5.NewAvatar() -- Line: 150
    -- upvalues: emptyOptions (copy)
    return {
        wasPunching = false,
        wasDead = false,
        lastPunchAt = (-1 / 0),
        punchSeq = 0,
        slots = {},
        lastNow = os.clock(),
        spin = {
            arm1Spin = 0,
            arm2Spin = 0,
            punchAge = 0
        },
        lastOptions = emptyOptions()
    };
end;

local function isGroundPet(p9) -- Line: 163
    local v10 = p9 and p9.rr and p9.rr.UpdatePet;

    if not (v10 and v10.acts) then
        return false;
    end;

    for _, v in ipairs(v10.acts) do
        if v.t == "ContextUpdate" and (v.type == "SetPetWalkRunJump" or v.type == "SetPetFlyWalk") then
            return true;
        end;
    end;

    return false;
end;

local function getPetFollowDist(p11) -- Line: 174
    local v12 = p11 and p11.rr and p11.rr.UpdatePet;

    if v12 and v12.acts then
        for _, v in ipairs(v12.acts) do
            if v.t == "ContextUpdate" and (v.type == "SetPetWalkRunJump" or v.type == "SetPetFlyWalk") then
                local v13 = v.sets and v.sets["PetWalkRunJump.followDist"];

                if type(v13) == "number" and v13 > 0 then
                    return v13, true;
                end;
            end;
        end;
    end;

    return 28, false;
end;

local function withItemState(p14: table, p15: any) -- Line: 192
    if type(p15.vr) == "table" then
        p14.__vr = p15.vr;
    end;

    local v16 = p15.opt and p15.opt.OnEquipTag;

    if type(v16) == "string" and v16 ~= "" then
        p14.__tags = {
            [v16] = true
        };
    end;

    return p14;
end;

local function makeSlotInstance(p17: number, p18: string, p19: any, p20: number) -- Line: 199
    -- upvalues: isGroundPet (copy), getPetFollowDist (copy), StateMachine (copy), Animations (copy), Particles (copy), withItemState (copy), Vars (copy)
    local v21;

    if isGroundPet(p19) then
        local v22, v23 = getPetFollowDist(p19);
        v21 = {
            x = 0,
            y = 0,
            vx = 0,
            vy = 0,
            facing = 1,
            onGround = true,
            groundY = 0,
            chasing = false,
            initialized = false,
            followDist = v22,
            explicitDist = v23
        };
    else
        v21 = nil;
    end;

    return {
        itemId = p17,
        slot = p18,
        doc = p19,
        sm = StateMachine.New(p19.sm, p20),
        anim = Animations.New(),
        particles = Particles.New(),
        vars = withItemState(Vars.Clone(p19.var), p19),
        pet = v21
    };
end;

local function standable(p24: number, p25: number) -- Line: 229
    -- upvalues: u2 (ref), TileConfig (copy), NONE (copy)
    if not u2 then
        return false;
    end;

    local v26 = u2.At("Foreground", p24, p25);

    if v26 then
        v26 = v26:GetAttribute("ItemId");
    end;

    local v27;

    if typeof(v26) == "number" then
        v27 = TileConfig.GetItem(v26);
    else
        v27 = nil;
    end;

    local v28;

    if v27 == nil then
        v28 = false;
    else
        v28 = v27.collisionType ~= NONE;
    end;

    return v28;
end;

local function groundAt(p29: number, p30: number) -- Line: 237
    -- upvalues: u2 (ref), TileConfig (copy), u4 (copy), standable (copy)
    if not u2 then
        return nil;
    end;

    local TILE_SIZE_X = TileConfig.TILE_SIZE_X;
    local TILE_SIZE_Y = TileConfig.TILE_SIZE_Y;
    local math_floor_ret = math.floor((p29 * u4 + TILE_SIZE_X / 2) / TILE_SIZE_X);
    local math_floor_ret2 = math.floor((-p30 * u4 - 0.01 + TILE_SIZE_Y / 2) / TILE_SIZE_Y);

    for i = math_floor_ret2 + 1, math_floor_ret2 - 3, -1 do
        if standable(math_floor_ret, i) and not standable(math_floor_ret, i + 1) then
            return -((i + 0.5) * TILE_SIZE_Y) / u4;
        end;

        local _ = i;
    end;

    return nil;
end;

local function stepGroundPet(p31: table, p32: any, p33: table) -- Line: 250
    -- upvalues: u4 (copy), groundAt (copy)
    if p32.isMannequin or p32.headOnly then
        return;
    end;

    local v34 = p32.worldPos.X / u4;
    local v35 = -p32.worldPos.Y / u4 + p32.torsoY + 32 - (p32.sitting and 0 or p33.clothingOffsetFromShoes);

    if p32.onGround or not p31.initialized then
        p31.groundY = v35;
    end;

    if not p31.initialized then
        p31.x = v34 - p32.facing * p31.followDist;
        p31.y = p31.groundY;
        p31.vx = 0;
        p31.vy = 0;
        p31.facing = p32.facing;
        p31.onGround = true;
        p31.chasing = false;
        p31.initialized = true;

        return;
    end;

    if math.abs(v34 - p31.x) > 175 or math.abs(v35 - p31.y) > 160 then
        p31.x = v34 - p32.facing * p31.followDist;
        p31.y = v35;
        p31.vx = 0;
        p31.vy = 0;
        p31.facing = p32.facing;
        p31.onGround = true;
        p31.chasing = false;

        return;
    end;

    local dt = p32.dt;
    local v36 = v34 - p31.x;
    local v37 = v34 - p32.facing * p31.followDist - p31.x;

    if math.abs(v36) > p31.followDist + 12 or math.abs(p32.vx) > 25 and math.abs(v37) > 14 or math.abs(v36) < 14 and math.abs(v37) > 14 then
        p31.chasing = true;
    elseif math.abs(v37) <= 4 and math.abs(p32.vx) < 12 then
        p31.chasing = false;
    end;

    local v38 = 0;

    if p31.chasing then
        local math_abs_ret = math.abs(v37);

        if math_abs_ret > 1 then
            local v39 = math_abs_ret > 50 and 270 or math_abs_ret / 50 * 145 + 125;

            if dt > 0 then
                v39 = math.min(v39, math_abs_ret / dt);
            end;

            v38 = (v37 >= 0 and 1 or -1) * v39;
        end;
    else
        v38 = p31.onGround and math.abs(p32.vx) < 12 and 0 or v38;
    end;

    if dt > 0 then
        local math_clamp_ret = math.clamp(dt * 14, 0, 1);
        p31.vx = p31.vx + (v38 - p31.vx) * math_clamp_ret;

        if v38 == 0 and math.abs(p31.vx) < 2 then
            p31.vx = 0;
        end;

        p31.x = p31.x + p31.vx * dt;
    end;

    if p32.punching then
        p31.facing = v34 + p32.targetPx.X >= p31.x and 1 or -1;
    elseif math.abs(p31.vx) > 8 then
        p31.facing = p31.vx > 0 and 1 or -1;
    end;

    local v40 = groundAt(p31.x, p31.y) or p31.groundY;

    if not p31.onGround then
        p31.vy = math.min(p31.vy + 820 * dt, 480);
        p31.y = p31.y + p31.vy * dt;

        if p31.vy >= 0 and v40 <= p31.y then
            p31.y = v40;
            p31.vy = 0;
            p31.onGround = true;
        end;

        return;
    end;

    if v40 >= p31.y - 8 and v35 >= p31.y - 34 then
        if p31.y + 8 < v40 then
            p31.onGround = false;
            p31.vy = 20;

            return;
        end;

        p31.y = v40;
        p31.vy = 0;

        return;
    end;

    local v41 = p31.y - math.min(v40, v35) + 16;
    local v42 = math.max(26, v41) * 1640;
    local math_sqrt_ret = math.sqrt(v42);
    p31.vy = -math.clamp(math_sqrt_ret, 220, 420);
    p31.onGround = false;
end;

local function rotateVec(p43: number, p44: number, p45: number) -- Line: 346
    if p45 == 0 then
        return p43, p44;
    end;

    local math_rad_ret = math.rad(p45);
    local math_cos_ret = math.cos(math_rad_ret);
    local math_sin_ret = math.sin(math_rad_ret);

    return p43 * math_cos_ret - p44 * math_sin_ret, p43 * math_sin_ret + p44 * math_cos_ret;
end;

local function parseHookOffset(p46: string?) -- Line: 353
    if not p46 or p46 == "" then
        return nil, nil;
    end;

    local string_match_ret, v47 = string.match(p46, "^%s*([%-%.%d]+)%s*,%s*([%-%.%d]+)%s*$");

    if string_match_ret and v47 then
        return tonumber(string_match_ret), tonumber(v47);
    end;

    return nil, nil;
end;

local function hookAnchor(p48: string, p49: string?, p50: any) -- Line: 362
    local v51 = p50.armAngle * p50.facing;
    local v52 = p50.backArmAngle * p50.facing;

    if p49 == "playerCenter" then
        return 0, p50.torsoY + 16, 0;
    end;

    if p49 == "playerGround" then
        return 0, p50.torsoY + 32, 0;
    end;

    if p49 == "shoulder" then
        return p50.backPivotPx.X, p50.backPivotPx.Y, v52;
    end;

    if p48 == "center" or p48 == "head" then
        return 0, p50.torsoY + 16, 0;
    end;

    if p48 == "behind" then
        return 0, p50.torsoY + 8, 0;
    end;

    if p48 == "frontHand" then
        local X = p50.frontPivotPx.X;
        local Y = p50.frontPivotPx.Y;
        local v53, v54;

        if p49 and p49 ~= "" then
            local string_match_ret, v55 = string.match(p49, "^%s*([%-%.%d]+)%s*,%s*([%-%.%d]+)%s*$");

            if string_match_ret and v55 then
                v53 = tonumber(string_match_ret);
                v54 = tonumber(v55);
            else
                v53 = nil;
                v54 = nil;
            end;
        else
            v53 = nil;
            v54 = nil;
        end;

        if v53 and v54 then
            local v56 = v53 * p50.facing;
            local v57;

            if v51 == 0 then
                v57 = v56;
            else
                local math_rad_ret = math.rad(v51);
                local math_cos_ret = math.cos(math_rad_ret);
                local math_sin_ret = math.sin(math_rad_ret);
                v57 = v56 * math_cos_ret - v54 * math_sin_ret;
                v54 = v56 * math_sin_ret + v54 * math_cos_ret;
            end;

            X = X + v57;
            Y = Y + v54;
        end;

        return X, Y, v51;
    end;

    if p48 ~= "backHand" then
        if p48 ~= "frontArmCell" and p48 ~= "backArmCell" then
            if p48 == "frontArm" then
                return p50.frontPivotPx.X, p50.frontPivotPx.Y, v51;
            end;

            if p48 == "backArm" then
                return p50.backPivotPx.X, p50.backPivotPx.Y, v52;
            end;

            return 0, p50.torsoY + 32, 0;
        end;

        local v58 = p48 == "frontArmCell";
        local v59;

        if v58 then
            v59 = p50.frontPivotPx;
        else
            v59 = p50.backPivotPx;
        end;

        if v58 then
            v52 = v51;
        end;

        local facing = p50.facing;
        local v60, v61;

        if v52 == 0 then
            v60 = facing;
            v61 = 4;
        else
            local math_rad_ret = math.rad(v52);
            local math_cos_ret = math.cos(math_rad_ret);
            local math_sin_ret = math.sin(math_rad_ret);
            v60 = facing * math_cos_ret - math_sin_ret * 4;
            v61 = facing * math_sin_ret + math_cos_ret * 4;
        end;

        return v59.X + v60, v59.Y - 1 + v61, v52;
    end;

    local X = p50.backPivotPx.X;
    local Y = p50.backPivotPx.Y;
    local v62 = 4 * p50.facing;
    local v63, v64;

    if v52 == 0 then
        v63 = v62;
        v64 = 5;
    else
        local math_rad_ret = math.rad(v52);
        local math_cos_ret = math.cos(math_rad_ret);
        local math_sin_ret = math.sin(math_rad_ret);
        v63 = v62 * math_cos_ret - math_sin_ret * 5;
        v64 = v62 * math_sin_ret + math_cos_ret * 5;
    end;

    local v65 = X + v63;
    local v66 = Y + v64;
    local v67, v68;

    if p49 and p49 ~= "" then
        local string_match_ret, v69 = string.match(p49, "^%s*([%-%.%d]+)%s*,%s*([%-%.%d]+)%s*$");

        if string_match_ret and v69 then
            v67 = tonumber(string_match_ret);
            v68 = tonumber(v69);
        else
            v67 = nil;
            v68 = nil;
        end;
    else
        v67 = nil;
        v68 = nil;
    end;

    if v67 and v68 then
        local v70 = v67 * p50.facing;
        local v71;

        if v52 == 0 then
            v71 = v70;
        else
            local math_rad_ret = math.rad(v52);
            local math_cos_ret = math.cos(math_rad_ret);
            local math_sin_ret = math.sin(math_rad_ret);
            v71 = v70 * math_cos_ret - v68 * math_sin_ret;
            v68 = v70 * math_sin_ret + v68 * math_cos_ret;
        end;

        v65 = v65 + v71;
        v66 = v66 + v68;
    end;

    return v65, v66, v52;
end;

local u72 = {
    OnPunchStart = true,
    OnPunchBegin = true,
    OnPunchUpdate = true,
    OnDamagedTile = true,
    OnDestroyedTile = true
};

local function aggregateOptions(p73: table) -- Line: 430
    -- upvalues: emptyOptions (copy), u8 (copy), u6 (copy), u72 (copy)
    local v74 = emptyOptions();

    for _, v in ipairs(u8) do
        local v75 = p73.slots[v];

        if v75 then
            local opt = v75.doc.opt;

            if opt then
                if opt.HideAvatar == true then
                    v74.hideAvatar = true;
                    v74.hasXmlPunch = true;
                end;

                if opt.HideAvatarOnDeath == true then
                    v74.hideAvatarOnDeath = true;
                end;

                if type(opt.UserNameOffset) == "number" and type(opt.HideAvatarOnState) ~= "string" then
                    v74.userNameOffset = math.max(v74.userNameOffset, opt.UserNameOffset);
                end;

                if opt.ShoesHidesBodyLegs == true or opt.IsRidingBird == true then
                    v74.shoesHidesBodyLegs = true;
                end;

                if type(opt.ClothingOffsetFromShoes) == "number" then
                    v74.clothingOffsetFromShoes = v74.clothingOffsetFromShoes + opt.ClothingOffsetFromShoes;
                end;

                if opt.IsToRenderPants == false then
                    v74.hidePants = true;
                end;

                if opt.RenderBackArmBuild == false then
                    v74.renderBackArmBuild = false;
                end;

                if opt.DisableWalkAnimation == true then
                    v74.disableWalkAnimation = true;
                end;

                if opt.ShouldHover == true then
                    v74.shouldHover = true;
                end;

                if opt.RenderFrontArmInTheFront == true then
                    v74.renderFrontArmInTheFront = true;
                end;

                if opt.RenderBackArmInTheFront == true then
                    v74.renderBackArmInTheFront = true;
                end;

                if opt.RenderBackArmAfterItem == true then
                    v74.renderBackArmAfterItem = true;
                end;

                if opt.PunchSoundOverride ~= nil then
                    v74.hasXmlPunch = true;
                end;
            end;

            local rr = v75.doc.rr;

            if rr then
                if rr.OnPunchStart or (rr.OnPunchUpdate or (rr.OnPunchBegin or (rr.UpdatePunch or (rr.OnDamagedTile or rr.OnDestroyedTile)))) then
                    v74.hasXmlPunch = true;
                end;

                if rr.RenderHand then
                    v74.hideSlots.FrontArm = true;
                end;

                if rr.RenderBackHand then
                    v74.hideSlots.BackArm = true;
                end;

                if opt and opt.HideAvatar == true then
                    v74.hideSlots[v] = true;
                else
                    local v76 = v;

                    for _, v2 in ipairs(u6) do
                        if v2.slot == v76 and (rr[v2.hook] and not rr[v2.hook].pre) then
                            v74.hideSlots[v76] = true;
                            break;
                        end;
                    end;
                end;
            end;

            if v75.doc.ps then
                for _, v2 in pairs(v75.doc.ps) do
                    if v2.updateStage and u72[v2.updateStage] then
                        v74.hasXmlPunch = true;
                        break;
                    end;
                end;
            end;
        end;
    end;

    return v74;
end;

local function triggerStageParticles(p77: table, p78: string, p79: any, p80: number, p81: number, p82: boolean) -- Line: 490
    -- upvalues: StateMachine (copy), Particles (copy)
    local ps = p77.doc.ps;

    if not ps then
        return;
    end;

    for i, v in pairs(ps) do
        if v.updateStage == p78 and (not v.updateState or StateMachine.Matches(p77.sm, v.updateState)) then
            Particles.TriggerUpdate(p77.particles, i, p77.doc, p77.anim, p79, p77.vars, p80, p81, p82);
        end;
    end;
end;

function v5.Update(p83: table, p84: function, p85: any, p86) -- Line: 510
    -- upvalues: u8 (copy), makeSlotInstance (copy), emptyOptions (copy), aggregateOptions (copy), stepGroundPet (copy), u4 (copy), StateMachine (copy), Animations (copy), Actions (copy), triggerStageParticles (copy), Particles (copy), u6 (copy), u7 (copy), hookAnchor (copy), ItemVisualEffects (copy)
    local math_clamp_ret = math.clamp(p85.now - p83.lastNow, 0, 0.1);
    p83.lastNow = p85.now;
    p85.dt = math_clamp_ret;
    local v87 = false;

    for _, v in ipairs(u8) do
        local v88 = p85.slots[v] or 0;
        local v89 = p83.slots[v];

        if v88 > 0 then
            local v90 = p84(v88);

            if v90 then
                v87 = true;

                if not v89 or v89.itemId ~= v88 then
                    p83.slots[v] = makeSlotInstance(v88, v, v90, p85.now);
                end;
            else
                p83.slots[v] = nil;
            end;
        else
            p83.slots[v] = nil;
        end;
    end;

    if not v87 then
        local v91 = emptyOptions();
        p83.lastOptions = v91;
        p83.wasPunching = p85.punching;
        p83.wasDead = p85.dead;

        return {
            active = false,
            draws = {},
            transforms = {},
            options = v91
        };
    end;

    local v92;

    if p85.punchAt > 0 then
        v92 = p85.punchAt > p83.lastPunchAt + 0.12;
    else
        v92 = false;
    end;

    local v93 = p85.punching and (v92 or not p83.wasPunching);
    local v94 = not p85.punching and p83.wasPunching;
    local v95 = p85.dead and not p83.wasDead;
    local v96 = not p85.dead and p83.wasDead;

    if v93 then
        if p85.punchAt > 0 then
            p83.lastPunchAt = p85.punchAt;
        end;

        p83.punchSeq = p83.punchSeq + 1;
        p83.spin.arm1Spin = 0;
        p83.spin.arm2Spin = 0;
        p83.spin.punchAge = 0;
    elseif p85.punching then
        local spin = p83.spin;
        spin.punchAge = spin.punchAge + math_clamp_ret;
    else
        p83.spin.arm1Spin = 0;
        p83.spin.arm2Spin = 0;
        p83.spin.punchAge = 0;
    end;

    p85.punchSeq = p83.punchSeq;
    p83.wasPunching = p85.punching;
    p83.wasDead = p85.dead;
    local v97 = p85.brokenSeq or 0;
    local v98;

    if v97 == 0 then
        v98 = false;
    else
        v98 = v97 ~= p83.lastBrokenSeq;
    end;

    p83.lastBrokenSeq = v97;
    local v99 = p85.brokenPx or p85.targetPx;
    local v100 = aggregateOptions(p83);
    p83.lastOptions = v100;
    local v101 = {};
    local v102 = {};
    local v103 = {};
    local v104 = nil;

    for _, v in ipairs(u8) do
        local v105 = p83.slots[v];

        if v105 then
            local doc = v105.doc;
            local rr = doc.rr;
            local v106 = {};
            v101[v] = v106;

            if v105.pet then
                stepGroundPet(v105.pet, p85, v100);

                if v105.pet.initialized then
                    local v107 = p85.worldPos.X / u4 - v105.pet.x;
                    local v108 = -p85.worldPos.Y / u4 + p85.torsoY + 32 - v105.pet.y;
                    p85.petVx = v105.pet.vx;
                    p85.petVy = v105.pet.vy;
                    p85.petOnGround = v105.pet.onGround;
                    p85.petFacing = v105.pet.facing;
                    p85.petDist = math.sqrt(v107 * v107 + v108 * v108);
                end;
            end;

            StateMachine.Update(v105.sm, doc.sm, p85, v105.vars, v105.anim.finished);
            Animations.Update(v105.anim, doc.an, v105.sm, p85, v105.vars);

            if doc.opt and (type(doc.opt.HideAvatarOnState) == "string" and StateMachine.Matches(v105.sm, doc.opt.HideAvatarOnState)) then
                v100.hideAvatar = true;

                if type(doc.opt.UserNameOffset) == "number" then
                    v100.userNameOffset = math.max(v100.userNameOffset, doc.opt.UserNameOffset);
                    v104 = v;
                else
                    v104 = v;
                end;
            end;

            local v109 = {
                burst = false,
                z = 64,
                behind = false,
                originX = 0,
                baseRot = 0,
                doc = doc,
                ctx = p85,
                custom = v105.vars,
                sm = v105.sm,
                anim = v105.anim,
                particles = v105.particles,
                draws = v102,
                transforms = v103,
                spin = p83.spin,
                renderedSystems = v106,
                originY = p85.torsoY + 32,
                clothingTint = p86
            };

            if v93 then
                v109.burst = true;

                if rr and rr.OnPunchBegin then
                    Actions.RunHook(rr.OnPunchBegin, v109);
                end;

                triggerStageParticles(v105, "OnPunchBegin", p85, v109.originX, v109.originY, true);

                if rr and rr.OnPunchStart then
                    Actions.RunHook(rr.OnPunchStart, v109);
                end;

                triggerStageParticles(v105, "OnPunchStart", p85, v109.originX, v109.originY, true);

                if p85.targetWorld ~= nil then
                    local Y = p85.targetPx.Y;
                    v109.originX = p85.targetPx.X;
                    v109.originY = Y;

                    if rr and rr.OnDamagedTile then
                        Actions.RunHook(rr.OnDamagedTile, v109);
                    end;

                    triggerStageParticles(v105, "OnDamagedTile", p85, p85.targetPx.X, p85.targetPx.Y, true);
                    local v110 = p85.torsoY + 32;
                    v109.originX = 0;
                    v109.originY = v110;
                end;

                v109.burst = false;
            end;

            if v98 then
                v109.burst = true;
                local Y = v99.Y;
                v109.originX = v99.X;
                v109.originY = Y;

                if rr and rr.OnDestroyedTile then
                    Actions.RunHook(rr.OnDestroyedTile, v109);
                end;

                triggerStageParticles(v105, "OnDestroyedTile", p85, v99.X, v99.Y, true);
                local v111 = p85.torsoY + 32;
                v109.originX = 0;
                v109.originY = v111;
                v109.burst = false;
            end;

            if p85.punching then
                if rr and rr.OnPunchUpdate then
                    Actions.RunHook(rr.OnPunchUpdate, v109);
                end;

                if rr and rr.UpdatePunch then
                    Actions.RunHook(rr.UpdatePunch, v109);
                end;

                triggerStageParticles(v105, "OnPunchUpdate", p85, v109.originX, v109.originY, false);
            end;

            if v94 and (rr and rr.OnPunchStop) then
                Actions.RunHook(rr.OnPunchStop, v109);
            end;

            if v95 then
                v109.burst = true;

                if rr and rr.OnKilled then
                    Actions.RunHook(rr.OnKilled, v109);
                end;

                if rr and rr.OnDeath then
                    Actions.RunHook(rr.OnDeath, v109);
                end;

                triggerStageParticles(v105, "OnKilled", p85, v109.originX, v109.originY, true);
                v109.burst = false;

                if rr and rr.SwitchOffClothingParticles then
                    Actions.RunHook(rr.SwitchOffClothingParticles, v109);
                end;
            end;

            if v96 then
                v109.burst = true;

                if rr and rr.OnRespawned then
                    Actions.RunHook(rr.OnRespawned, v109);
                end;

                triggerStageParticles(v105, "OnRespawned", p85, v109.originX, v109.originY, true);
                v109.burst = false;
            end;

            if rr and rr.Update then
                Actions.RunHook(rr.Update, v109);
            end;

            if not (p85.dead or (p85.headOnly or p85.isMannequin)) then
                if rr and rr.AddClothingParticles then
                    Actions.RunHook(rr.AddClothingParticles, v109);
                end;

                triggerStageParticles(v105, "AddClothingParticles", p85, v109.originX, v109.originY, false);
            end;

            Particles.StepAll(v105.particles, p85, doc, v105.anim, v105.vars);

            if v105.pet then
                p85.petVx = nil;
                p85.petVy = nil;
                p85.petOnGround = nil;
                p85.petFacing = nil;
                p85.petDist = nil;
            end;
        end;
    end;

    if v103.arm2Angle ~= nil and not v103.arm2Additive then
        p85.armAngle = v103.arm2Angle;
    end;

    if v103.arm1Angle ~= nil and not v103.arm1Additive then
        p85.backArmAngle = v103.arm1Angle;
    end;

    if not (p85.dead and v100.hideAvatarOnDeath) then
        for _, v in ipairs(u6) do
            if v.hook ~= "RenderTransform" and (not p85.headOnly or u7[v.hook]) then
                local v112 = v;

                for _, v2 in ipairs(u8) do
                    if not v104 or v2 == v104 then
                        local v113 = p83.slots[v2];

                        if v113 then
                            local v114 = v101[v2];
                            local rr = v113.doc.rr;

                            if rr then
                                rr = rr[v112.hook];
                            end;

                            local v115;

                            if rr then
                                v115 = rr.val;
                            else
                                v115 = nil;
                            end;

                            local v116, v117, v118 = hookAnchor(v112.anchor, v115, p85);

                            if v112.hook == "RenderFaceItem" then
                                local v119 = ItemVisualEffects[v113.itemId];

                                if v119 == 23 or v119 == 24 then
                                    v117 = v117 - 16;
                                end;
                            elseif v112.hook == "RenderPet" and v113.pet then
                                if v113.pet.initialized and not (p85.isMannequin or p85.headOnly) then
                                    v116 = v113.pet.x - p85.worldPos.X / u4;
                                    v117 = v113.pet.y - -p85.worldPos.Y / u4;
                                else
                                    if v113.pet.explicitDist then
                                        v116 = -p85.facing * v113.pet.followDist;
                                    end;

                                    v117 = p85.torsoY + 32 - (p85.sitting and 0 or v100.clothingOffsetFromShoes);
                                end;
                            end;

                            if not (p85.dead or (p85.headOnly or p85.isMannequin)) then
                                triggerStageParticles(v113, v112.hook, p85, v116, v117, false);
                            end;

                            local z = v112.z;

                            if v112.hook == "RenderBackHandItem" and (v103.arm1Angle ~= nil or (v103.arm1Target == true or v100.renderBackArmInTheFront)) then
                                z = v100.renderBackArmAfterItem and 37 or 40;
                            elseif v112.hook == "RenderHandItem" and v100.renderFrontArmInTheFront then
                                z = 49;
                            elseif v112.hook == "RenderBackHand" then
                                z = p85.backArmZ or z;
                            end;

                            if rr and (v112.hook == "RenderHand" and p85.frontArmShown == false or v112.hook == "RenderBackHand" and p85.backArmShown == false) then
                                rr = nil;
                            end;

                            if rr then
                                local v120 = {
                                    burst = false,
                                    doc = v113.doc,
                                    ctx = p85,
                                    custom = v113.vars,
                                    sm = v113.sm,
                                    anim = v113.anim,
                                    particles = v113.particles,
                                    draws = v102,
                                    transforms = v103,
                                    spin = p83.spin,
                                    renderedSystems = v114,
                                    z = z,
                                    behind = v112.behind,
                                    originX = v116,
                                    originY = v117,
                                    baseRot = v118,
                                    clothingTint = p86
                                };
                                local v121;

                                if v112.hook == "RenderPet" and (v113.pet and (v113.pet.initialized and not (p85.isMannequin or p85.headOnly))) then
                                    v121 = v113.pet.facing < 0;
                                else
                                    v121 = nil;
                                end;

                                v120.flipXOverride = v121;
                                Actions.RunHook(rr, v120);
                            end;

                            if v113.doc.ps then
                                for i, v3 in pairs(v113.doc.ps) do
                                    if v3.renderStage == v112.hook then
                                        v114[i] = true;
                                        Particles.EmitDrawCmds(v113.particles, i, p85, z, v112.behind, v102);
                                    end;
                                end;
                            end;
                        end;
                    end;
                end;
            end;
        end;

        if not (p85.headOnly or p85.isMannequin) then
            for _, v in ipairs(u8) do
                local v122 = p83.slots[v];

                if v122 then
                    Particles.EmitAllUnrendered(v122.particles, v101[v], p85, v102);
                end;
            end;
        end;
    end;

    return {
        active = true,
        draws = v102,
        transforms = v103,
        options = v100
    };
end;

return v5;