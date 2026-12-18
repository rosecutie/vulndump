-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local Shared = ReplicatedStorage:WaitForChild("Shared");
local AssetImages = require(Shared.AssetImages);
local FishTrainingConfig = require(Shared.FishTrainingConfig);
local InventoryChrome = require(Shared.InventoryChrome);
local ItemAtlas = require(Shared.ItemAtlas);
local TileConfig = require(Shared.TileConfig);
local TileIndex = require(Shared.TileIndex);
local TileMath = require(Shared.TileMath);
local WorldSprites = require(Shared.WorldSprites);
local FOREGROUND = TileConfig.Layers.FOREGROUND;
local TRAINING_PORT = FishTrainingConfig.TRAINING_PORT;
local u1 = TileConfig.TILE_SIZE_X / 32;
local Color3_fromRGB_ret = Color3.fromRGB(255, 255, 0);
local Color3_fromRGB_ret2 = Color3.fromRGB(201, 242, 101);
local Color3_fromRGB_ret3 = Color3.fromRGB(92, 118, 48);
local Color3_fromRGB_ret4 = Color3.fromRGB(255, 224, 175);
local Color3_fromRGB_ret5 = Color3.fromRGB(155, 235, 145);
local Color3_fromRGB_ret6 = Color3.fromRGB(110, 215, 95);
local Color3_fromRGB_ret7 = Color3.fromRGB(185, 200, 255);
local Color3_fromRGB_ret8 = Color3.fromRGB(255, 130, 120);
local Color3_fromRGB_ret9 = Color3.fromRGB(155, 165, 172);
local Color3_new_ret = Color3.new(1, 1, 1);
local FLAGS = FishTrainingConfig.FLAGS;
local u2 = TileConfig.TILE_SIZE_X * 10;
local u3 = AssetImages.Get("particles.png");
local Vector2_new_ret = Vector2.new(384, 64);
local Vector2_new_ret2 = Vector2.new(480, 64);
local Vector2_new_ret3 = Vector2.new(12, 12);
local Vector2_new_ret4 = Vector2.new(6, 6);
local u4 = AssetImages.Get("gui_box_upwhite.png");
local _ = Players.LocalPlayer;
local u5 = {};
local u6 = WorldSprites.Layer("FishTanks");
local u7 = WorldSprites.Clock();
local Random_new_ret = Random.new();
local u8 = nil;
local u9 = -1;

local function range(p10: number, p11: number) -- Line: 93
    -- upvalues: Random_new_ret (copy)
    return p10 + Random_new_ret:NextNumber() * (p11 - p10);
end;

local function idAt(p12: string, p13: number, p14: number) -- Line: 97
    -- upvalues: TileIndex (copy)
    local v15 = TileIndex.At(p12, p13, -p14);

    if v15 then
        v15 = v15.id;
    end;

    return v15;
end;

local function isTank(p16: number, p17: number) -- Line: 102
    -- upvalues: TileIndex (copy)
    local v18 = TileIndex.At("Background", p16, -p17);

    if v18 then
        v18 = v18.id;
    end;

    return v18 == 3004;
end;

local table_freeze_ret = table.freeze({ { 1, 0 }, { -1, 0 }, { 0, 1 }, { 0, -1 } });
local table_freeze_ret2 = table.freeze({ { 1, 0 }, { -1, 0 }, { 0, 1 }, { 0, -1 }, { 1, 1 }, { 1, -1 }, { -1, 1 }, { -1, -1 } });

local function cellKey(p19: number, p20: number) -- Line: 116
    return (p19 + 1024) * 2048 + (p20 + 1024);
end;

local function buildConnectedCells(p21: number, p22: number) -- Line: 122
    -- upvalues: table_freeze_ret (copy), TileIndex (copy)
    local v23 = {
        [(p21 + 1024) * 2048 + (p22 + 1024)] = true
    };
    local v24 = { p21 };
    local v25 = 1;
    local v26 = 1;
    local v27 = { p22 };

    while true do
        if v25 > #v24 or v26 >= 256 then
            return v23;
        end;

        local v28 = v24[v25];
        local v29 = v27[v25];
        v25 = v25 + 1;

        for _, v in ipairs(table_freeze_ret) do
            local v30 = v28 + v[1];
            local v31 = v29 + v[2];
            local v32 = (v30 + 1024) * 2048 + (v31 + 1024);

            if not v23[v32] then
                local v33 = TileIndex.At("Background", v30, -v31);

                if v33 then
                    v33 = v33.id;
                end;

                if v33 == 3004 then
                    v23[v32] = true;
                    v26 = v26 + 1;
                    table.insert(v24, v30);
                    table.insert(v27, v31);

                    if v26 >= 256 then
                        break;
                    end;
                end;
            end;
        end;
    end;
end;

local function paceOf(p34: number) -- Line: 147
    local v35 = (250 - math.min(p34, 240)) / 50;

    return math.max(0.25, v35);
end;

local function tankShape(p36: number, p37: number) -- Line: 152
    -- upvalues: TileIndex (copy)
    for i = 3, 2, -1 do
        local v38 = i;

        for i2 = p36 - i + 1, p36 do
            local v39 = i2;

            for i3 = p37 - v38 + 1, p37 do
                local v40 = i3;
                local v41 = true;

                for i4 = v39, v39 + v38 - 1 do
                    local v42 = i4;

                    for i5 = v40, v40 + v38 - 1 do
                        local v43 = TileIndex.At("Background", v42, -i5);

                        if v43 then
                            v43 = v43.id;
                        end;

                        if v43 ~= 3004 then
                            v41 = false;
                            break;
                        end;

                        local _ = i5;
                    end;

                    if not v41 then
                        break;
                    end;
                end;

                if v41 then
                    return v38, v39 * 32 + v38 * 16, v40 * 32 + v38 * 16;
                end;
            end;
        end;
    end;

    return 1, p36 * 32 + 16, p37 * 32 + 16;
end;

local function scaleOf(p44: number) -- Line: 173
    if p44 < 50 then
        return p44 / 50 + 0.1;
    end;

    return (p44 - 50) / 150 + 1.1;
end;

local function canBeHere(p45: table, p46: table, p47: number, p48: number, p49: number?) -- Line: 178
    local v50 = p49 or p46.scale;
    local v51 = v50 * 16;
    local v52 = p46.x + p47 - v51;
    local v53 = p46.y + p48 - v51;
    local v54 = v53 + v50 * 32 - 0.001;
    local cells = p45.cells;

    for i = math.floor(v52 / 32), math.floor((v52 + v50 * 32 - 0.001) / 32) do
        local v55 = i;

        for i2 = math.floor(v53 / 32), math.floor(v54 / 32) do
            if not cells[(v55 + 1024) * 2048 + (i2 + 1024)] then
                return false;
            end;

            local _ = i2;
        end;
    end;

    return true;
end;

local function nudgeIntoTank(u56: table, u57: table) -- Line: 192
    -- upvalues: canBeHere (copy), table_freeze_ret2 (copy)
    if canBeHere(u56, u57, 0, 0) then
        return;
    end;

    local v58 = math.ceil(u57.scale * 16) + 4;
    local v59 = u56.homeX - u57.x;
    local v60 = u56.homeY - u57.y;
    local math_sqrt_ret = math.sqrt(v59 * v59 + v60 * v60);
    local v61 = math_sqrt_ret <= 0.01 and 0 or v59 / math_sqrt_ret;
    local v62 = math_sqrt_ret <= 0.01 and 0 or v60 / math_sqrt_ret;
    local cells = u56.cells;

    local function acceptOffset(p63: number, p64: number) -- Line: 201
        -- upvalues: u57 (copy), cells (copy), canBeHere (ref), u56 (copy)
        local math_floor_ret = math.floor((u57.x + p63 * 0.5) / 32);
        local math_floor_ret2 = math.floor((u57.y + p64 * 0.5) / 32);

        if not cells[(math_floor_ret + 1024) * 2048 + (math_floor_ret2 + 1024)] then
            return false;
        end;

        if not canBeHere(u56, u57, p63, p64) then
            return false;
        end;

        local v65 = u57;
        v65.x = v65.x + p63;
        local v66 = u57;
        v66.y = v66.y + p64;

        return true;
    end;

    for _, v in ipairs({ 2, 4, 8, 12, 16, 20, 24, 28, 32 }) do
        if v58 < v then
            break;
        end;

        if math_sqrt_ret > 0.01 and acceptOffset(v61 * v, v62 * v) then
            return;
        end;

        local v67 = v;

        for _, v2 in ipairs(table_freeze_ret2) do
            if acceptOffset(v2[1] * v67, v2[2] * v67) then
                return;
            end;
        end;
    end;

    local homeY = u56.homeY;
    u57.x = u56.homeX;
    u57.y = homeY;

    if not canBeHere(u56, u57, 0, 0) then
        local scale = u57.scale;
        local math_max_ret = math.max(0.45, u56.size - 0.15);
        u57.scale = math.min(scale, math_max_ret);
    end;
end;

local function turnToward(p68: number, p69: number, p70: number) -- Line: 233
    local v71 = (p69 - p68 + 540) % 360 - 180;

    if math.abs(v71) <= p70 then
        return p69 % 360;
    end;

    if v71 <= 0 then
        p70 = -p70;
    end;

    return (p68 + p70) % 360;
end;

local function update(p72: table, p73: table, p74: number) -- Line: 240
    -- upvalues: canBeHere (copy), nudgeIntoTank (copy), FLAGS (copy), Random_new_ret (copy)
    if p73.targetScale and math.abs(p73.scale - p73.targetScale) > 0.005 then
        p73.scale = p73.scale + (p73.targetScale - p73.scale) * math.min(1, p74 * 4);
    end;

    if not canBeHere(p72, p73, 0, 0) then
        nudgeIntoTank(p72, p73);
    end;

    local v75 = p73.flags or 0;

    if p73.training and bit32.band(v75, FLAGS.DEAD) ~= 0 then
        local v76 = p72.homeY - p72.size * 16 + p73.scale * 16 + 2;
        p73.vx = math.clamp(p73.vx, -6, 6);

        if math.abs(p73.vx) < 2 then
            p73.vx = p73.vx < 0 and -4 or 4;
        end;

        if canBeHere(p72, p73, p73.vx * p74, 0) then
            p73.x = p73.x + p73.vx * p74;
        else
            p73.vx = -p73.vx;
        end;

        local v77 = (v76 - p73.y) * math.min(1, p74 * 1.8);

        if canBeHere(p72, p73, 0, v77) then
            p73.y = p73.y + v77;
        end;

        p73.angle = 0;

        return;
    end;

    local v78 = (250 - math.min(p73.lb, 240)) / 50;
    local math_max_ret = math.max(0.25, v78);
    local v79 = 1;
    local v80 = 1;

    if p73.training then
        if bit32.band(v75, FLAGS.OVERFED) == 0 then
            if bit32.band(v75, FLAGS.FIGHTING) == 0 then
                if bit32.band(v75, FLAGS.STRESSED) == 0 then
                    if bit32.band(v75, FLAGS.HUNGRY + FLAGS.STARVING) ~= 0 then
                        v79 = 0.72;
                    end;
                else
                    v80 = 0.5;
                    v79 = 1.38;
                end;
            else
                v80 = 0.35;
                v79 = 1.65;
            end;
        else
            v79 = 0.35;
        end;
    end;

    p73.timer = p73.timer - p74;

    if p73.timer <= 0 then
        p73.timer = p73.timer + (0 + Random_new_ret:NextNumber() * 3) * (p73.lb + 50) / 50 * v80;
        p73.vx = (-30 + Random_new_ret:NextNumber() * 60) * math_max_ret * v79;
        p73.vy = (-10 + Random_new_ret:NextNumber() * 20) * math_max_ret * v79;
    end;

    local v81 = p73.vx * p74;

    if canBeHere(p72, p73, v81, 0) then
        p73.x = p73.x + v81;
    else
        local v82 = 0;

        for i = 1, 4 do
            local v83 = (v82 + v81) * 0.5;
            local v84;

            if canBeHere(p72, p73, v83, 0) then
                v82 = v83;
                v84 = i;
            else
                v81 = v83;
                v84 = i;
            end;
        end;

        if v82 ~= 0 then
            p73.x = p73.x + v82;
        end;

        local v85 = (8 + Random_new_ret:NextNumber() * 22) * math_max_ret * v79;

        if p73.vx > 0 then
            v85 = -v85;
        end;

        p73.vx = v85;
    end;

    local v86 = p73.vy * p74;

    if canBeHere(p72, p73, 0, v86) then
        p73.y = p73.y + v86;
    else
        local v87 = 0;

        for i = 1, 4 do
            local v88 = (v87 + v86) * 0.5;
            local v89;

            if canBeHere(p72, p73, 0, v88) then
                v87 = v88;
                v89 = i;
            else
                v86 = v88;
                v89 = i;
            end;
        end;

        if v87 ~= 0 then
            p73.y = p73.y + v87;
        end;

        local v90 = (3 + Random_new_ret:NextNumber() * 7) * math_max_ret * v79;

        if p73.vy > 0 then
            v90 = -v90;
        end;

        p73.vy = v90;
    end;

    local v91;

    if p73.vy < 0 then
        v91 = p73.vy + 360;
    else
        v91 = p73.vy;
    end;

    local angle = p73.angle;
    local v92 = math.sqrt(p73.vx * p73.vx + p73.vy * p73.vy) * p74;
    local v93 = (v91 - angle + 540) % 360 - 180;
    local v94;

    if math.abs(v93) <= v92 then
        v94 = v91 % 360;
    else
        if v93 <= 0 then
            v92 = -v92;
        end;

        v94 = (angle + v92) % 360;
    end;

    p73.angle = v94;
end;

local function newFish(p95: table, p96: number, p97: number, p98: boolean, p99: number?, p100: number?, p101: number?) -- Line: 319
    -- upvalues: ItemAtlas (copy), FishTrainingConfig (copy), Random_new_ret (copy), AssetImages (copy), update (copy)
    local v102 = ItemAtlas[p96];

    if not v102 then
        return nil;
    end;

    local v103 = (250 - math.min(p97, 240)) / 50;
    local math_max_ret = math.max(0.25, v103);
    local v104 = p99 ~= nil;
    local v105;

    if v104 then
        local v106 = FishTrainingConfig.VisualScale(p99);
        v105 = math.min(v106, p95.size - 0.15);
    else
        local v107;

        if p97 < 50 then
            v107 = p97 / 50 + 0.1;
        else
            v107 = (p97 - 50) / 150 + 1.1;
        end;

        local math_max_ret2 = math.max(0.45, p95.size - 0.12);
        v105 = math.min(v107, 2, math_max_ret2);
    end;

    local math_max_ret2 = math.max(0.45, v105);
    local v108 = {
        angle = 0,
        id = p96,
        lb = p97,
        perfect = p98,
        x = p95.homeX,
        y = p95.homeY,
        vx = (-30 + Random_new_ret:NextNumber() * 60) * math_max_ret,
        vy = (-10 + Random_new_ret:NextNumber() * 20) * math_max_ret,
        scale = math_max_ret2,
        targetScale = math_max_ret2,
        timer = (0 + Random_new_ret:NextNumber() * 4) * p97 / 20,
        image = AssetImages.Get(v102.sheet),
        cell = Vector2.new(v102.x, v102.y),
        training = v104,
        level = p99,
        flags = p100 or 0,
        deadUntil = p101 or 0
    };

    for i = 1, 60 do
        update(p95, v108, 0.03333333333333333);
        local _ = i;
    end;

    return v108;
end;

local function releaseFish(p109: table) -- Line: 339
    -- upvalues: WorldSprites (copy)
    if p109.sprite then
        WorldSprites.Release(p109.sprite);
    end;

    if p109.halo then
        WorldSprites.Release(p109.halo);
    end;

    if p109.badge then
        WorldSprites.Release(p109.badge);
    end;

    p109.sprite = nil;
    p109.halo = nil;
    p109.badge = nil;
end;

local function totalFish() -- Line: 346
    -- upvalues: u5 (copy)
    local v110 = 0;

    for _, v in pairs(u5) do
        v110 = v110 + #v.fish;
    end;

    return v110;
end;

local function destroyDeadTimer(p111: table) -- Line: 352
    if p111.deadTimerAnchor then
        p111.deadTimerAnchor:Destroy();
        p111.deadTimerAnchor = nil;
        p111.deadTimerLabel = nil;
    end;

    p111.deadTimerUntil = 0;
    p111.deadPermanent = false;
end;

local function ensureDeadTimer(p112: table, p113: number, p114: boolean) -- Line: 362
    -- upvalues: TileMath (copy), FOREGROUND (copy), u2 (copy), InventoryChrome (copy), Color3_new_ret (copy)
    p112.deadTimerUntil = p113;
    p112.deadPermanent = p114;

    if not p112.deadTimerAnchor then
        local Part = Instance.new("Part");
        Part.Name = "TrainingDeadTimer";
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.Transparency = 1;
        Part.Size = Vector3.new(0.2, 0.2, 0.2);
        Part.Position = TileMath.GridToWorld(p112.col, -p112.row, FOREGROUND) + Vector3.new(0, 1.35, 0.3);
        Part.Parent = workspace;
        local BillboardGui = Instance.new("BillboardGui");
        BillboardGui.Name = "DeadTimerGui";
        BillboardGui.Size = UDim2.fromOffset(108, 24);
        BillboardGui.AlwaysOnTop = false;
        BillboardGui.MaxDistance = u2;
        BillboardGui.Parent = Part;
        local Frame = Instance.new("Frame");
        Frame.BackgroundColor3 = Color3.fromRGB(132, 24, 42);
        Frame.BackgroundTransparency = 0.12;
        Frame.BorderSizePixel = 0;
        Frame.Size = UDim2.fromScale(1, 1);
        Frame.Parent = BillboardGui;
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim.new(0, 4);
        UICorner.Parent = Frame;
        local TextLabel = Instance.new("TextLabel");
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = InventoryChrome.FONT;
        TextLabel.TextColor3 = Color3_new_ret;
        TextLabel.TextSize = 12;
        TextLabel.Size = UDim2.fromScale(1, 1);
        TextLabel.Text = p114 and "PERMANENT" or "REVIVE";
        TextLabel.Parent = Frame;
        p112.deadTimerAnchor = Part;
        p112.deadTimerLabel = TextLabel;
    end;
end;

local function parseTrainingAttr(p115) -- Line: 409
    if typeof(p115) ~= "string" or p115 == "" then
        return nil, nil, nil, nil, nil, nil;
    end;

    local v116, v117, v118, v119, v120, v121 = p115:match("^(%d+):(%d+):(%d+):(%d+):(%d+):(%d+)$");

    if v116 then
        return tonumber(v116), tonumber(v117), tonumber(v118), tonumber(v119), tonumber(v120), tonumber(v121);
    end;

    return nil, nil, nil, nil, nil, nil;
end;

local function syncTraining(p122: table) -- Line: 417
    -- upvalues: WorldSprites (copy), FLAGS (copy), FishTrainingConfig (copy), ensureDeadTimer (copy), u5 (copy), newFish (copy)
    local Attribute = p122.tile:GetAttribute("fishtraining_state");
    local v123, v124, v125, v126, v127, v128;

    if typeof(Attribute) == "string" and Attribute ~= "" then
        local v129, v130, v131, v132, v133, v134 = Attribute:match("^(%d+):(%d+):(%d+):(%d+):(%d+):(%d+)$");

        if v129 then
            v123 = tonumber(v129);
            v124 = tonumber(v130);
            v125 = tonumber(v131);
            v126 = tonumber(v132);
            v127 = tonumber(v133);
            v128 = tonumber(v134);
        else
            v123 = nil;
            v124 = nil;
            v125 = nil;
            v126 = nil;
            v127 = nil;
            v128 = nil;
        end;
    else
        v123 = nil;
        v124 = nil;
        v125 = nil;
        v126 = nil;
        v127 = nil;
        v128 = nil;
    end;

    if not (v123 and (v124 and (v125 and (v126 and (v127 and v128))))) then
        for _, v in ipairs(p122.fish) do
            if v.sprite then
                WorldSprites.Release(v.sprite);
            end;

            if v.halo then
                WorldSprites.Release(v.halo);
            end;

            if v.badge then
                WorldSprites.Release(v.badge);
            end;

            v.sprite = nil;
            v.halo = nil;
            v.badge = nil;
        end;

        table.clear(p122.fish);
        p122.dirtyLevel = 0;

        if p122.dirtyOverlay then
            WorldSprites.Release(p122.dirtyOverlay);
            p122.dirtyOverlay = nil;
        end;

        if p122.deadTimerAnchor then
            p122.deadTimerAnchor:Destroy();
            p122.deadTimerAnchor = nil;
            p122.deadTimerLabel = nil;
        end;

        p122.deadTimerUntil = 0;
        p122.deadPermanent = false;

        return;
    end;

    p122.dirtyLevel = bit32.band(v125, FLAGS.DIRTY) == 0 and 0 or math.clamp((FishTrainingConfig.DIRTY_THRESHOLD - v126) / FishTrainingConfig.DIRTY_THRESHOLD, 0.25, 1);
    local v135 = bit32.band(v125, FLAGS.DEAD) ~= 0;
    local v136 = bit32.band(v125, FLAGS.DEAD_FIGHT) ~= 0;

    if v135 then
        ensureDeadTimer(p122, v127, v136 or (v127 <= 0 and true or v127 <= workspace:GetServerTimeNow()));
    else
        if p122.deadTimerAnchor then
            p122.deadTimerAnchor:Destroy();
            p122.deadTimerAnchor = nil;
            p122.deadTimerLabel = nil;
        end;

        p122.deadTimerUntil = 0;
        p122.deadPermanent = false;
    end;

    local v137 = p122.fish[1];

    if not (v137 and (v137.training and v137.id == v123)) then
        for _, v in ipairs(p122.fish) do
            if v.sprite then
                WorldSprites.Release(v.sprite);
            end;

            if v.halo then
                WorldSprites.Release(v.halo);
            end;

            if v.badge then
                WorldSprites.Release(v.badge);
            end;

            v.sprite = nil;
            v.halo = nil;
            v.badge = nil;
        end;

        table.clear(p122.fish);
        local v138 = 0;

        for _, v in pairs(u5) do
            v138 = v138 + #v.fish;
        end;

        local v139 = v138 < 100 and newFish(p122, v123, v128, true, v124, v125, v127);

        if v139 then
            table.insert(p122.fish, v139);
        end;

        return;
    end;

    v137.level = v124;
    v137.flags = v125;
    v137.deadUntil = v127;
    v137.lb = v128;
    local v140 = FishTrainingConfig.VisualScale(v124);
    local math_min_ret = math.min(v140, p122.size - 0.15);
    v137.targetScale = math.max(0.45, math_min_ret);
end;

local function resetTank(p141: table) -- Line: 459
    -- upvalues: WorldSprites (copy), tankShape (copy), buildConnectedCells (copy), syncTraining (copy), u5 (copy), newFish (copy)
    for _, v in ipairs(p141.fish) do
        if v.sprite then
            WorldSprites.Release(v.sprite);
        end;

        if v.halo then
            WorldSprites.Release(v.halo);
        end;

        if v.badge then
            WorldSprites.Release(v.badge);
        end;

        v.sprite = nil;
        v.halo = nil;
        v.badge = nil;
    end;

    table.clear(p141.fish);

    if p141.dirtyOverlay then
        WorldSprites.Release(p141.dirtyOverlay);
        p141.dirtyOverlay = nil;
    end;

    if p141.deadTimerAnchor then
        p141.deadTimerAnchor:Destroy();
        p141.deadTimerAnchor = nil;
        p141.deadTimerLabel = nil;
    end;

    p141.deadTimerUntil = 0;
    p141.deadPermanent = false;
    p141.reshapeAt = nil;
    local v142, v143, v144 = tankShape(p141.col, p141.row);
    p141.size = v142;
    p141.homeX = v143;
    p141.homeY = v144;
    p141.cells = buildConnectedCells(p141.col, p141.row);

    if p141.isTraining then
        syncTraining(p141);

        return;
    end;

    p141.glow = p141.tile:GetAttribute("fishtank_glow") == true;
    local Attribute = p141.tile:GetAttribute("fishtank_fish");

    if typeof(Attribute) ~= "string" then
        return;
    end;

    local v145 = 0;

    for _, v in pairs(u5) do
        v145 = v145 + #v.fish;
    end;

    local v146 = 100 - v145;

    for i, v, v2 in string.gmatch(Attribute, "(%d+):(%d+):(%d)") do
        local v147 = tonumber(v);

        if v146 <= 0 then
            break;
        end;

        local v148;

        if v147 < 50 then
            v148 = v147 / 50 + 0.1;
        else
            v148 = (v147 - 50) / 150 + 1.1;
        end;

        if v148 < p141.size then
            local v149 = newFish(p141, tonumber(i), v147, v2 == "1");

            if v149 then
                table.insert(p141.fish, v149);
                v146 = v146 - 1;
            end;
        end;
    end;
end;

local function sinPulse(p150: number, p151: number) -- Line: 492
    return p150 <= 0 and 0 or math.sin(p151 % p150 / p150 * 2 * 3.141592653589793);
end;

local function badgeInfoFor(p152: number) -- Line: 497
    -- upvalues: FLAGS (copy), FishTrainingConfig (copy), u3 (copy), Vector2_new_ret (copy), Vector2_new_ret2 (copy), ItemAtlas (copy), AssetImages (copy)
    local v153 = nil;

    if bit32.band(p152, FLAGS.DEAD) == 0 then
        if bit32.band(p152, FLAGS.FIGHTING) ~= 0 then
            return u3, Vector2_new_ret;
        end;

        if bit32.band(p152, FLAGS.SICK + FLAGS.INFECTED) == 0 then
            if bit32.band(p152, FLAGS.OVERFED) ~= 0 then
                return u3, Vector2_new_ret2;
            end;

            if bit32.band(p152, FLAGS.HUNGRY + FLAGS.STARVING) ~= 0 then
                v153 = FishTrainingConfig.FISH_FLAKES;
            end;
        else
            v153 = FishTrainingConfig.FISH_MEDICINE;
        end;
    elseif bit32.band(p152, FLAGS.DEAD_FIGHT) == 0 then
        v153 = FishTrainingConfig.FISH_REVIVER;
    end;

    local v154 = v153 and ItemAtlas[v153];

    if v154 then
        return AssetImages.Get(v154.sheet), Vector2.new(v154.x, v154.y);
    end;

    return nil, nil;
end;

local function draw(p155: table, p156: table, p157: number, p158: number) -- Line: 519
    -- upvalues: WorldSprites (copy), u6 (copy), FLAGS (copy), FishTrainingConfig (copy), Color3_new_ret (copy), Color3_fromRGB_ret9 (copy), Color3_fromRGB_ret8 (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret4 (copy), u1 (copy), Random_new_ret (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy), badgeInfoFor (copy)
    local sprite = p156.sprite;

    if not sprite then
        sprite = WorldSprites.Acquire(u6, p157);

        if not sprite then
            return;
        end;

        sprite.label.ZIndex = 2;
        p156.sprite = sprite;
    end;

    local v159 = p156.flags or 0;
    local v160;

    if p156.training == true then
        v160 = bit32.band(v159, FLAGS.DEAD) ~= 0;
    else
        v160 = false;
    end;

    local v161;

    if p156.training == true and (p156.level or 1) >= FishTrainingConfig.MAX_LEVEL then
        v161 = not v160;
    else
        v161 = false;
    end;

    local scale = p156.scale;
    local v162;

    if v160 then
        v162 = 0;
    else
        local v163 = 30 - math.abs(p156.vx);
        local v164 = math.max(0, v163) + 10;
        local v165 = math.floor(v164) * 100;
        v162 = (v165 <= 0 and 0 or math.sin(p158 % v165 / v165 * 2 * 3.141592653589793)) * 0.03;
    end;

    local v166 = scale * (v162 + 1);
    local scale2 = p156.scale;
    local v167;

    if v160 then
        v167 = 0;
    else
        local v168 = 30 - math.abs(p156.vy);
        local v169 = math.max(0, v168) + 5;
        local v170 = math.floor(v169) * 100;
        v167 = (v170 <= 0 and 0 or math.sin(p158 % v170 / v170 * 2 * 3.141592653589793)) * 0.03;
    end;

    local v171 = scale2 * (v167 + 1);
    local v172 = p156.vx < 0;
    local v173 = 0;
    local v174 = 0;
    local v175 = 0;
    local v176 = Color3_new_ret;

    if p156.training then
        if v160 then
            v176 = Color3_fromRGB_ret9;
            v174 = math.sin(p158 * 0.002) * 1.5;
        elseif bit32.band(v159, FLAGS.FIGHTING) == 0 then
            if bit32.band(v159, FLAGS.INFECTED) == 0 then
                if bit32.band(v159, FLAGS.SICK) == 0 then
                    if bit32.band(v159, FLAGS.OVERFED) == 0 then
                        if bit32.band(v159, FLAGS.STRESSED) == 0 then
                            if bit32.band(v159, FLAGS.HUNGRY + FLAGS.STARVING) ~= 0 then
                                v176 = Color3_fromRGB_ret4;
                            end;
                        else
                            v176 = Color3_fromRGB_ret7;
                        end;
                    else
                        v175 = math.sin(p158 * 0.008) * 22;
                    end;
                else
                    v176 = Color3_fromRGB_ret5;
                end;
            else
                v176 = Color3_fromRGB_ret6;
                v173 = math.sin(p158 * 0.028) * 0.8;
            end;
        else
            if math.sin(p158 * 0.025) > 0 then
                v176 = Color3_fromRGB_ret8;
            end;

            v173 = math.sin(p158 * 0.04) * 1.4;
        end;
    end;

    local v177 = (p156.x + v173 - 16) * u1;
    local v178 = -(p156.y + v174 - 16) * u1;
    local v179;

    if v172 then
        v179 = -p156.angle;
    else
        v179 = p156.angle;
    end;

    local v180 = v179 + v175;
    local v181 = p156.cell + Vector2.new(v172 and 31.9 or 0.1, v160 and 31.9 or 0.1);
    local Vector2_new_ret5 = Vector2.new(v172 and -31.8 or 31.8, v160 and -31.8 or 31.8);
    local v182;

    if p155.glow then
        v182 = p156.perfect or v161;
    else
        v182 = v161;
    end;

    if v182 then
        local halo = p156.halo;

        if not halo then
            halo = WorldSprites.Acquire(u6, p157);

            if halo then
                halo.label.ZIndex = 1;
            end;

            p156.halo = halo;
        end;

        if halo then
            local v183;

            if v161 then
                v183 = math.sin(p158 * 0.006) * 0.06 + 1.06;
            else
                v183 = 0 + Random_new_ret:NextNumber() * 0.1 + 1;
            end;

            WorldSprites.Look(halo, p156.image, v181, Vector2_new_ret5);
            WorldSprites.Place(halo, v177, v178, v166 * 32 * v183 * u1, v171 * 32 * v183 * u1);
            WorldSprites.Style(halo, v180, v161 and 0.42 or 0.5);
            local v184;

            if v161 then
                v184 = Color3_fromRGB_ret2;
            else
                v184 = Color3_fromRGB_ret;
            end;

            WorldSprites.Tint(halo, v184);
        end;
    elseif p156.halo then
        WorldSprites.Release(p156.halo);
        p156.halo = nil;
    end;

    local v185, v186;

    if p156.training and v159 ~= 0 then
        v185, v186 = badgeInfoFor(v159);
    else
        v185 = nil;
        v186 = nil;
    end;

    if v185 and v186 then
        local badge = p156.badge;

        if not badge then
            badge = WorldSprites.Acquire(u6, p157);

            if badge then
                badge.label.ZIndex = 3;
            end;

            p156.badge = badge;
        end;

        if badge then
            local v187 = math.sin(p158 * 0.005) * 2;
            WorldSprites.Look(badge, v185, v186 + Vector2.new(0.1, 0.1), Vector2.new(31.8, 31.8));
            WorldSprites.Place(badge, v177, v178 + (v171 * 16 + 9 + v187) * u1, 15 * u1, 15 * u1);
            WorldSprites.Style(badge, 0, 0);
            WorldSprites.Tint(badge, Color3_new_ret);
        end;
    elseif p156.badge then
        WorldSprites.Release(p156.badge);
        p156.badge = nil;
    end;

    WorldSprites.Look(sprite, p156.image, v181, Vector2_new_ret5);
    WorldSprites.Place(sprite, v177, v178, v166 * 32 * u1, v171 * 32 * u1);
    WorldSprites.Style(sprite, v180, 0);
    WorldSprites.Tint(sprite, v176);
end;

local function drawDirtyOverlay(p188: table, p189: number) -- Line: 618
    -- upvalues: WorldSprites (copy), u6 (copy), u1 (copy), u4 (copy), Vector2_new_ret3 (copy), Vector2_new_ret4 (copy), Color3_fromRGB_ret3 (copy)
    if not p188.isTraining or p188.dirtyLevel <= 0 then
        if p188.dirtyOverlay then
            WorldSprites.Release(p188.dirtyOverlay);
            p188.dirtyOverlay = nil;
        end;

        return;
    end;

    local dirtyOverlay = p188.dirtyOverlay;

    if not dirtyOverlay then
        dirtyOverlay = WorldSprites.Acquire(u6, p189);

        if dirtyOverlay then
            dirtyOverlay.label.ZIndex = 4;
        end;

        p188.dirtyOverlay = dirtyOverlay;
    end;

    if dirtyOverlay then
        local v190 = (p188.homeX - 16) * u1;
        local v191 = -(p188.homeY - 16) * u1;
        local v192 = p188.size * 32 * u1;
        WorldSprites.Look(dirtyOverlay, u4, Vector2_new_ret3, Vector2_new_ret4);
        WorldSprites.Place(dirtyOverlay, v190, v191, v192, v192);
        WorldSprites.Style(dirtyOverlay, 0, (math.clamp(0.76 - p188.dirtyLevel * 0.22, 0.52, 0.76)));
        WorldSprites.Tint(dirtyOverlay, Color3_fromRGB_ret3);
    end;
end;

local function untrack(p193) -- Line: 642
    -- upvalues: u5 (copy), WorldSprites (copy)
    local v194 = u5[p193];

    if not v194 then
        return;
    end;

    u5[p193] = nil;

    for _, v in ipairs(v194.fish) do
        if v.sprite then
            WorldSprites.Release(v.sprite);
        end;

        if v.halo then
            WorldSprites.Release(v.halo);
        end;

        if v.badge then
            WorldSprites.Release(v.badge);
        end;

        v.sprite = nil;
        v.halo = nil;
        v.badge = nil;
    end;

    if v194.dirtyOverlay then
        WorldSprites.Release(v194.dirtyOverlay);
        v194.dirtyOverlay = nil;
    end;

    if v194.deadTimerAnchor then
        v194.deadTimerAnchor:Destroy();
        v194.deadTimerAnchor = nil;
        v194.deadTimerLabel = nil;
    end;

    v194.deadTimerUntil = 0;
    v194.deadPermanent = false;
end;

local function track(p195) -- Line: 655
    -- upvalues: TRAINING_PORT (copy), FOREGROUND (copy), u8 (ref), u5 (copy), resetTank (copy)
    if not ((p195.id == 3002 or p195.id == TRAINING_PORT) and (p195.layer == FOREGROUND and (p195.world == u8 and not u5[p195]))) then
        return;
    end;

    local v196 = {
        size = 1,
        homeX = 0,
        homeY = 0,
        glow = false,
        dirtyLevel = 0,
        deadTimerUntil = 0,
        deadPermanent = false,
        tile = p195,
        col = p195.x,
        row = -p195.y,
        isTraining = p195.id == TRAINING_PORT,
        cells = {},
        fish = {}
    };
    u5[p195] = v196;
    local success, result = pcall(resetTank, v196);

    if not success then
        warn("[FishTankPresentation]", result);
    end;
end;

local function clear() -- Line: 667
    -- upvalues: u5 (copy), untrack (copy), WorldSprites (copy), u6 (copy)
    for i in pairs(u5) do
        untrack(i);
    end;

    WorldSprites.Clear(u6);
end;

local function follow(p197) -- Line: 674
    -- upvalues: u8 (ref), u5 (copy), untrack (copy), WorldSprites (copy), u6 (copy), TileIndex (copy), track (copy), FOREGROUND (copy)
    if p197 == u8 then
        return;
    end;

    for i in pairs(u5) do
        untrack(i);
    end;

    WorldSprites.Clear(u6);
    u8 = p197;

    if p197 then
        TileIndex.ForEach(track, p197, FOREGROUND);
    end;
end;

local u198 = TileIndex.Added(track);
local u199 = TileIndex.Removed(untrack);
local u203 = TileIndex.Changed(function(p200: any, p201: string) -- Line: 683
    -- upvalues: u5 (copy), syncTraining (copy), resetTank (copy)
    local v202 = u5[p200];

    if not v202 then
        return;
    end;

    if v202.isTraining and p201 == "fishtraining_state" then
        syncTraining(v202);

        return;
    end;

    if not (v202.isTraining or p201 ~= "fishtank_fish" and p201 ~= "fishtank_glow") then
        resetTank(v202);
    end;
end);
local u205 = TileIndex.WorldChanged(function(p204) -- Line: 692
    -- upvalues: u8 (ref), u5 (copy), untrack (copy), WorldSprites (copy), u6 (copy), TileIndex (copy), track (copy), FOREGROUND (copy)
    if p204 == u8 then
        return;
    end;

    for i in pairs(u5) do
        untrack(i);
    end;

    WorldSprites.Clear(u6);
    u8 = p204;

    if p204 then
        TileIndex.ForEach(track, p204, FOREGROUND);
    end;
end);
local v206 = TileIndex.Current();

if v206 ~= u8 then
    for i in pairs(u5) do
        untrack(i);
    end;

    WorldSprites.Clear(u6);
    u8 = v206;

    if v206 then
        TileIndex.ForEach(track, v206, FOREGROUND);
    end;
end;

local u216 = RunService.PreRender:Connect(function() -- Line: 695
    -- upvalues: u5 (copy), TileIndex (copy), u9 (ref), buildConnectedCells (copy), tankShape (copy), resetTank (copy), WorldSprites (copy), u7 (copy), u6 (copy), TileMath (copy), update (copy), draw (copy), drawDirtyOverlay (copy)
    if next(u5) == nil then
        return;
    end;

    local os_clock_ret = os.clock();
    local v207 = TileIndex.Version();

    if v207 ~= u9 then
        u9 = v207;

        for _, v in pairs(u5) do
            v.cells = buildConnectedCells(v.col, v.row);
            local v208, v209, v210 = tankShape(v.col, v.row);

            if v208 ~= v.size or (v209 ~= v.homeX or v210 ~= v.homeY) then
                v.reshapeAt = os_clock_ret + 2;
            end;
        end;
    end;

    for _, v in pairs(u5) do
        if v.reshapeAt and v.reshapeAt <= os_clock_ret then
            resetTank(v);
        end;
    end;

    local v211, v212 = WorldSprites.Due(u7, os_clock_ret, WorldSprites.Interval());

    if not v211 then
        return;
    end;

    local math_min_ret = math.min(v212, 0.1);
    WorldSprites.Fit(u6);
    local v213 = TileMath.PlaneZ() + 0.0375;
    local v214 = os_clock_ret * 1000;
    local ServerTimeNow = workspace:GetServerTimeNow();

    for _, v in pairs(u5) do
        local v215 = v;

        for _, v2 in ipairs(v.fish) do
            update(v215, v2, math_min_ret);
            draw(v215, v2, v213, v214);
        end;

        if v215.isTraining then
            drawDirtyOverlay(v215, v213);

            if v215.deadTimerLabel then
                if v215.deadPermanent or (v215.deadTimerUntil <= 0 or v215.deadTimerUntil <= ServerTimeNow) then
                    v215.deadTimerLabel.Text = "PERMANENT";
                else
                    local math_floor_ret = math.floor(v215.deadTimerUntil - ServerTimeNow);
                    local math_max_ret = math.max(0, math_floor_ret);
                    v215.deadTimerLabel.Text = string.format("%d:%02d:%02d", math_max_ret // 3600, math_max_ret % 3600 // 60, math_max_ret % 60);
                end;
            end;
        end;
    end;
end);
script.Destroying:Once(function() -- Line: 742
    -- upvalues: u216 (copy), u198 (copy), u199 (copy), u203 (copy), u205 (copy), u5 (copy), untrack (copy), WorldSprites (copy), u6 (copy)
    u216:Disconnect();
    u198();
    u199();
    u203();
    u205();

    for i in pairs(u5) do
        untrack(i);
    end;

    WorldSprites.Clear(u6);
end);