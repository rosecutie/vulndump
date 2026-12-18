-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local TweenService = game:GetService("TweenService");
local Shared = ReplicatedStorage:WaitForChild("Shared");
local GameAudio = require(Shared:WaitForChild("GameAudio"));
local InventoryChrome = require(Shared:WaitForChild("InventoryChrome"));
local ItemEffects = require(Shared:WaitForChild("ItemEffects"));
local ItemEffectsConfig = require(Shared:WaitForChild("ItemEffectsConfig"));
local TileConfig = require(Shared:WaitForChild("TileConfig"));
local TileMath = require(Shared:WaitForChild("TileMath"));
local WorldNames = require(Shared:WaitForChild("WorldNames"));
local TilePuffs = require(Shared:WaitForChild("TilePuffs"));
local LocalPlayer = Players.LocalPlayer;
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
local Events = ReplicatedStorage:WaitForChild("Events");
local ConsumableFx = Events:WaitForChild("ConsumableFx");
local ConsumableUsed = Events:WaitForChild("ConsumableUsed");
local u1 = TileConfig.TILE_SIZE_X / 32;
local FONT = InventoryChrome.FONT;
local Color3_fromRGB_ret = Color3.fromRGB(255, 220, 96);
local Random_new_ret = Random.new();
local u2 = (-1 / 0);
local u3 = nil;
local u4 = {};

local function point(p5: number, p6: number, p7: number?, p8: number?) -- Line: 62
    -- upvalues: TileMath (copy), u1 (copy)
    return TileMath.GridToWorld(p5, p6) + Vector3.new(0, 0, 1.2) + Vector3.new((p7 or 0) * 32 * u1, (p8 or 0) * 32 * u1, 0);
end;

local function shown(p9: vector) -- Line: 68
    -- upvalues: PlayerGui (copy), LocalPlayer (copy)
    local Attribute = PlayerGui:GetAttribute("GraphicDetail");

    if typeof(Attribute) == "number" and Attribute <= 0 then
        return false;
    end;

    local Character = LocalPlayer.Character;

    if Character then
        Character = Character.PrimaryPart;
    end;

    return Character == nil and true or (Character.Position - p9).Magnitude <= 120;
end;

local function thin(p10: number) -- Line: 76
    -- upvalues: PlayerGui (copy)
    local Attribute = PlayerGui:GetAttribute("GraphicDetail");

    if typeof(Attribute) ~= "number" or Attribute >= 1 then
        return p10;
    end;

    local math_floor_ret = math.floor(p10 * Attribute);

    return math.max(1, math_floor_ret);
end;

local function isThinned() -- Line: 82
    -- upvalues: PlayerGui (copy)
    local Attribute = PlayerGui:GetAttribute("GraphicDetail");
    local v11;

    if typeof(Attribute) == "number" then
        v11 = Attribute < 1;
    else
        v11 = false;
    end;

    return v11;
end;

local function formatCommas(p12: number) -- Line: 87
    local math_floor_ret = math.floor(p12);
    local v13 = tostring(math_floor_ret);
    local v14;

    repeat
        v13, v14 = string.gsub(v13, "^(-?%d+)(%d%d%d)", "%1,%2");
    until v14 == 0;

    return v13;
end;

local function getGoldenPopupFolder() -- Line: 96
    -- upvalues: u3 (ref)
    local v15 = u3;

    if v15 and v15.Parent == workspace then
        return v15;
    end;

    local Folder = Instance.new("Folder");
    Folder.Name = "GoldenHarvestPopups";
    Folder.Parent = workspace;
    u3 = Folder;

    return Folder;
end;

local function spawnGoldenPopup(p16: vector, p17: any) -- Line: 106
    -- upvalues: u3 (ref), u4 (copy), formatCommas (copy), Random_new_ret (copy), FONT (copy), Color3_fromRGB_ret (copy), TweenService (copy)
    local v18 = u3;

    if not v18 or v18.Parent ~= workspace then
        v18 = Instance.new("Folder");
        v18.Name = "GoldenHarvestPopups";
        v18.Parent = workspace;
        u3 = v18;
    end;

    for i = #u4, 1, -1 do
        local v19;

        if u4[i].Parent == nil then
            table.remove(u4, i);
            v19 = i;
        else
            v19 = i;
        end;
    end;

    while #u4 >= 10 do
        local table_remove_ret = table.remove(u4, 1);

        if table_remove_ret and table_remove_ret.Parent ~= nil then
            table_remove_ret:Destroy();
        end;
    end;

    local v20 = tonumber(p17);
    local v21 = not (v20 and (v20 > 0 and v20 == v20)) and "GOLDEN HARVEST!" or "+" .. formatCommas(v20) .. " GOLDEN!";
    local Part = Instance.new("Part");
    Part.Name = "GoldenHarvestPopup";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.1, 0.1, 0.1);
    local v22 = Random_new_ret:NextNumber(-0.2, 0.2);
    Part.Position = p16 + Vector3.new(v22, 0.35, 0);
    local BillboardGui = Instance.new("BillboardGui");
    BillboardGui.Name = "Popup";
    BillboardGui.Size = UDim2.fromOffset(220, 38);
    BillboardGui.AlwaysOnTop = true;
    BillboardGui.LightInfluence = 0;
    BillboardGui.MaxDistance = 120;
    BillboardGui.Parent = Part;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Shadow";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.Size = UDim2.fromScale(1, 1);
    TextLabel.Position = UDim2.fromOffset(1, 1);
    TextLabel.FontFace = FONT;
    TextLabel.TextSize = 20;
    TextLabel.TextColor3 = Color3.fromRGB(0, 0, 0);
    TextLabel.TextTransparency = 0.15;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel.ZIndex = 1;
    TextLabel.Text = v21;
    TextLabel.Parent = BillboardGui;
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.Name = "Face";
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.Size = UDim2.fromScale(1, 1);
    TextLabel2.Position = UDim2.fromOffset(0, 0);
    TextLabel2.FontFace = FONT;
    TextLabel2.TextSize = 20;
    TextLabel2.TextColor3 = Color3_fromRGB_ret;
    TextLabel2.TextTransparency = 0;
    TextLabel2.TextStrokeTransparency = 1;
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel2.ZIndex = 2;
    TextLabel2.Text = v21;
    TextLabel2.Parent = BillboardGui;
    Part.Parent = v18;
    table.insert(u4, Part);
    local v23 = TweenService:Create(Part, TweenInfo.new(0.85, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Position = Part.Position + Vector3.new(0, 1.1, 0)
    });
    local v24 = TweenService:Create(TextLabel2, TweenInfo.new(0.85, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
        TextTransparency = 1
    });
    local v25 = TweenService:Create(TextLabel, TweenInfo.new(0.85, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
        TextTransparency = 1
    });
    v23:Play();
    v24:Play();
    v25:Play();
    task.delay(0.9, function() -- Line: 195
        -- upvalues: u4 (ref), Part (copy)
        local table_find_ret = table.find(u4, Part);

        if table_find_ret then
            table.remove(u4, table_find_ret);
        end;

        if Part.Parent ~= nil then
            Part:Destroy();
        end;
    end);
end;

local function shell(u26: vector, u27: number) -- Line: 203
    -- upvalues: PlayerGui (copy), LocalPlayer (copy), Random_new_ret (copy), ItemEffects (copy), u1 (copy)
    local Attribute = PlayerGui:GetAttribute("GraphicDetail");
    local v28;

    if typeof(Attribute) == "number" and Attribute <= 0 then
        v28 = false;
    else
        local Character = LocalPlayer.Character;

        if Character then
            Character = Character.PrimaryPart;
        end;

        v28 = Character == nil and true or (Character.Position - u26).Magnitude <= 120;
    end;

    if not v28 then
        return;
    end;

    local math_floor_ret = math.floor(u27 * 28);
    local Attribute2 = PlayerGui:GetAttribute("GraphicDetail");

    if typeof(Attribute2) == "number" and Attribute2 < 1 then
        local math_floor_ret2 = math.floor(math_floor_ret * Attribute2);
        math_floor_ret = math.max(1, math_floor_ret2);
    end;

    local v29 = Random_new_ret:NextNumber(0, 360);

    for i = 1, math_floor_ret do
        ItemEffects.Emit(93, u26, v29 + i * 360 / math_floor_ret + Random_new_ret:NextNumber(-6, 6), Random_new_ret:NextNumber(90, 150) * u27);
        local _ = i;
    end;

    local math_floor_ret2 = math.floor(u27 * 10);
    local Attribute3 = PlayerGui:GetAttribute("GraphicDetail");

    if typeof(Attribute3) == "number" and Attribute3 < 1 then
        local math_floor_ret3 = math.floor(math_floor_ret2 * Attribute3);
        math_floor_ret2 = math.max(1, math_floor_ret3);
    end;

    for i = 1, math_floor_ret2 do
        ItemEffects.Emit(53, u26, 0, 0);
        local _ = i;
    end;

    task.delay(0.35, function() -- Line: 211
        -- upvalues: u27 (copy), PlayerGui (ref), Random_new_ret (ref), u1 (ref), ItemEffects (ref), u26 (copy)
        local math_floor_ret3 = math.floor(u27 * 10);
        local Attribute4 = PlayerGui:GetAttribute("GraphicDetail");

        if typeof(Attribute4) == "number" and Attribute4 < 1 then
            local math_floor_ret4 = math.floor(math_floor_ret3 * Attribute4);
            math_floor_ret3 = math.max(1, math_floor_ret4);
        end;

        for i = 1, math_floor_ret3 do
            local v30 = Random_new_ret:NextNumber(0, 6.283185307179586);
            local v31 = Random_new_ret:NextNumber(30, 55) * u27 * u1;
            local Emit = ItemEffects.Emit;
            local v32 = math.cos(v30) * v31;
            local v33 = math.sin(v30) * v31;
            Emit(102, u26 + Vector3.new(v32, v33, 0), 0, 0);
            local _ = i;
        end;
    end);
end;

local u34 = {};

local function puff(u35: number, u36: number) -- Line: 303
    -- upvalues: u34 (copy), WorldNames (copy), LocalPlayer (copy), TileConfig (copy), TilePuffs (copy), TileMath (copy)
    local v37 = u35 .. ":" .. u36;
    local os_clock_ret = os.clock();

    if os_clock_ret - (u34[v37] or (-1 / 0)) < 0.3 then
        return;
    end;

    u34[v37] = os_clock_ret;
    local u38 = WorldNames.Current(LocalPlayer);
    task.delay(TileConfig.CONSUMABLE_FLIGHT, function() -- Line: 309
        -- upvalues: WorldNames (ref), LocalPlayer (ref), u38 (copy), TilePuffs (ref), TileMath (ref), u35 (copy), u36 (copy), TileConfig (ref)
        if WorldNames.Current(LocalPlayer) ~= u38 then
            return;
        end;

        TilePuffs.Burst(TileMath.GridToWorld(u35, u36, TileConfig.Layers.FOREGROUND), TilePuffs.CONSUME, true);
    end);

    if next(u34) and math.random(50) == 1 then
        for i, v in pairs(u34) do
            if os_clock_ret - v > 5 then
                u34[i] = nil;
            end;
        end;
    end;
end;

local u113 = {
    puff = puff,

    fireworks = function(p39: number, p40: number) -- Line: 220, Name: fireworks
        -- upvalues: shell (copy), Random_new_ret (copy), TileMath (copy), u1 (copy)
        local v41 = Random_new_ret:NextNumber(-0.5, 0.5);
        local v42 = Random_new_ret:NextNumber(3.5, 4.5);
        shell(TileMath.GridToWorld(p39, p40) + Vector3.new(0, 0, 1.2) + Vector3.new((v41 or 0) * 32 * u1, (v42 or 0) * 32 * u1, 0), 1);
    end,

    superfireworks = function(u43: number, u44: number) -- Line: 224, Name: superFireworks
        -- upvalues: shell (copy), Random_new_ret (copy), TileMath (copy), u1 (copy)
        for i = 0, 2 do
            task.delay(i * 0.3, function() -- Line: 226
                -- upvalues: shell (ref), u43 (copy), u44 (copy), Random_new_ret (ref), TileMath (ref), u1 (ref)
                local v45 = Random_new_ret:NextNumber(-2.5, 2.5);
                local v46 = Random_new_ret:NextNumber(3.5, 5.5);
                shell(TileMath.GridToWorld(u43, u44) + Vector3.new(0, 0, 1.2) + Vector3.new((v45 or 0) * 32 * u1, (v46 or 0) * 32 * u1, 0), 1.3);
            end);
            local _ = i;
        end;
    end,

    lantern = function(p47: number, p48: number) -- Line: 233, Name: lantern
        -- upvalues: TileMath (copy), u1 (copy), PlayerGui (copy), LocalPlayer (copy), ItemEffects (copy)
        local u49 = TileMath.GridToWorld(p47, p48) + Vector3.new(0, 0, 1.2) + Vector3.new(0 * u1, 0 * u1, 0);
        local Attribute = PlayerGui:GetAttribute("GraphicDetail");
        local v50;

        if typeof(Attribute) == "number" and Attribute <= 0 then
            v50 = false;
        else
            local Character = LocalPlayer.Character;

            if Character then
                Character = Character.PrimaryPart;
            end;

            v50 = Character == nil and true or (Character.Position - u49).Magnitude <= 120;
        end;

        if not v50 then
            return;
        end;

        task.spawn(function() -- Line: 236
            -- upvalues: u1 (ref), ItemEffects (ref), u49 (copy)
            local v51 = 0;

            while v51 < 3 do
                local v52 = math.sin(v51 * 3) * 6 * u1;
                ItemEffects.Emit(32, u49 + Vector3.new(v52, v51 * 60 * u1, 0), 0, 0);
                v51 = v51 + task.wait(0.08);
            end;
        end);
    end,

    autumn = function(u53: number, u54: number) -- Line: 248, Name: autumn
        -- upvalues: TileMath (copy), u1 (copy), PlayerGui (copy), LocalPlayer (copy), ItemEffects (copy), Random_new_ret (copy), shell (copy)
        local v55 = TileMath.GridToWorld(u53, u54) + Vector3.new(0, 0, 1.2) + Vector3.new(0 * u1, 0 * u1, 0);
        local Attribute = PlayerGui:GetAttribute("GraphicDetail");
        local v56;

        if typeof(Attribute) == "number" and Attribute <= 0 then
            v56 = false;
        else
            local Character = LocalPlayer.Character;

            if Character then
                Character = Character.PrimaryPart;
            end;

            v56 = Character == nil and true or (Character.Position - v55).Magnitude <= 120;
        end;

        if not v56 then
            return;
        end;

        local Attribute2 = PlayerGui:GetAttribute("GraphicDetail");
        local v57;

        if typeof(Attribute2) == "number" and Attribute2 < 1 then
            local math_floor_ret = math.floor(24 * Attribute2);
            v57 = math.max(1, math_floor_ret);
        else
            v57 = 24;
        end;

        for i = 1, v57 do
            task.delay(i * 0.03, function() -- Line: 252
                -- upvalues: ItemEffects (ref), u53 (copy), u54 (copy), Random_new_ret (ref), TileMath (ref), u1 (ref)
                local Emit = ItemEffects.Emit;
                local v58 = Random_new_ret:NextNumber(-3, 3);
                local v59 = Random_new_ret:NextNumber(1, 3);
                Emit(91, TileMath.GridToWorld(u53, u54) + Vector3.new(0, 0, 1.2) + Vector3.new((v58 or 0) * 32 * u1, (v59 or 0) * 32 * u1, 0), 0, 3);
            end);
            local _ = i;
        end;

        shell(TileMath.GridToWorld(u53, u54) + Vector3.new(0, 0, 1.2) + Vector3.new(0 * u1, 32 * u1, 0), 0.6);
    end,

    sparkle = function(p60: number, p61: number) -- Line: 259, Name: sparkle
        -- upvalues: TileMath (copy), u1 (copy), PlayerGui (copy), LocalPlayer (copy), ItemEffects (copy), Random_new_ret (copy)
        local v62 = TileMath.GridToWorld(p60, p61) + Vector3.new(0, 0, 1.2) + Vector3.new(0 * u1, 0 * u1, 0);
        local Attribute = PlayerGui:GetAttribute("GraphicDetail");
        local v63;

        if typeof(Attribute) == "number" and Attribute <= 0 then
            v63 = false;
        else
            local Character = LocalPlayer.Character;

            if Character then
                Character = Character.PrimaryPart;
            end;

            v63 = Character == nil and true or (Character.Position - v62).Magnitude <= 120;
        end;

        if not v63 then
            return;
        end;

        local Attribute2 = PlayerGui:GetAttribute("GraphicDetail");
        local v64;

        if typeof(Attribute2) == "number" and Attribute2 < 1 then
            local math_floor_ret = math.floor(8 * Attribute2);
            v64 = math.max(1, math_floor_ret);
        else
            v64 = 8;
        end;

        for i = 1, v64 do
            ItemEffects.Emit(93, v62, i * 45 + Random_new_ret:NextNumber(-10, 10), Random_new_ret:NextNumber(30, 60));
            local _ = i;
        end;

        local Attribute3 = PlayerGui:GetAttribute("GraphicDetail");
        local v65;

        if typeof(Attribute3) == "number" and Attribute3 < 1 then
            local math_floor_ret = math.floor(6 * Attribute3);
            v65 = math.max(1, math_floor_ret);
        else
            v65 = 6;
        end;

        for i = 1, v65 do
            local Emit = ItemEffects.Emit;
            local v66 = Random_new_ret:NextNumber(-12, 12);
            local v67 = Random_new_ret:NextNumber(-12, 12);
            Emit(102, v62 + Vector3.new(v66, v67, 0) * u1, 0, 0);
            local _ = i;
        end;
    end,

    sorrowghost = function(p68: number, p69: number) -- Line: 271, Name: sorrowGhost
        -- upvalues: TileMath (copy), u1 (copy), PlayerGui (copy), LocalPlayer (copy), ItemEffects (copy), Random_new_ret (copy)
        local u70 = TileMath.GridToWorld(p68, p69) + Vector3.new(0, 0, 1.2) + Vector3.new(0 * u1, 0 * u1, 0);
        local Attribute = PlayerGui:GetAttribute("GraphicDetail");
        local v71;

        if typeof(Attribute) == "number" and Attribute <= 0 then
            v71 = false;
        else
            local Character = LocalPlayer.Character;

            if Character then
                Character = Character.PrimaryPart;
            end;

            v71 = Character == nil and true or (Character.Position - u70).Magnitude <= 120;
        end;

        if not v71 then
            return;
        end;

        for i = 0, 2 do
            task.delay(i * 0.12, function() -- Line: 275
                -- upvalues: ItemEffects (ref), u70 (copy), Random_new_ret (ref), u1 (ref)
                local Emit = ItemEffects.Emit;
                local v72 = Random_new_ret:NextNumber(-10, 10);
                local v73 = Random_new_ret:NextNumber(-4, 8);
                Emit(106, u70 + Vector3.new(v72, v73, 0) * u1, 0, 0);
            end);
            local _ = i;
        end;
    end,

    dreamcatcher = function(p74: number, p75: number, p76: any) -- Line: 283, Name: dreamcatcher
        -- upvalues: TileMath (copy), u1 (copy), Players (copy), PlayerGui (copy), LocalPlayer (copy), ItemEffects (copy), ItemEffectsConfig (copy)
        local v77 = TileMath.GridToWorld(p74, p75) + Vector3.new(0, 0, 1.2) + Vector3.new(0 * u1, 0 * u1, 0);
        local v78 = 1;
        local v79;

        if typeof(p76) == "number" then
            v79 = Players:GetPlayerByUserId(p76);
        else
            v79 = false;
        end;

        if v79 then
            v79 = v79.Character;
        end;

        local v80;

        if v79 then
            v80 = v79.PrimaryPart;
        else
            v80 = v79;
        end;

        if v79 and (v80 and (v80.Position - v77).Magnitude < 192 * u1) then
            v78 = v79:GetAttribute("TopianFacing") == -1 and -1 or 1;
            v77 = Vector3.new(v80.Position.X + v78 * 26 * u1, v80.Position.Y + 6 * u1, v77.Z);
        end;

        local Attribute = PlayerGui:GetAttribute("GraphicDetail");
        local v81;

        if typeof(Attribute) == "number" and Attribute <= 0 then
            v81 = false;
        else
            local Character = LocalPlayer.Character;

            if Character then
                Character = Character.PrimaryPart;
            end;

            v81 = Character == nil and true or (Character.Position - v77).Magnitude <= 120;
        end;

        if not v81 then
            return;
        end;

        local v82 = v78 == 1 and 0 or 180;
        ItemEffects.Emit(1, v77, 0, 3);
        ItemEffects.Emit(ItemEffectsConfig.DREAM_FLASH, v77, v82, 40);
        ItemEffects.Emit(ItemEffectsConfig.DREAM_CORE, v77, v82, 30);
    end,

    cut_slice = function(p83: number, p84: number) -- Line: 322, Name: cutSlice
        -- upvalues: TileMath (copy), u1 (copy), PlayerGui (copy), LocalPlayer (copy), ItemEffects (copy), Random_new_ret (copy)
        local v85 = TileMath.GridToWorld(p83, p84) + Vector3.new(0, 0, 1.2) + Vector3.new(0 * u1, 0 * u1, 0);
        local Attribute = PlayerGui:GetAttribute("GraphicDetail");
        local v86;

        if typeof(Attribute) == "number" and Attribute <= 0 then
            v86 = false;
        else
            local Character = LocalPlayer.Character;

            if Character then
                Character = Character.PrimaryPart;
            end;

            v86 = Character == nil and true or (Character.Position - v85).Magnitude <= 120;
        end;

        if not v86 then
            return;
        end;

        ItemEffects.Emit(1, v85, 0, 2.2);
        local Attribute2 = PlayerGui:GetAttribute("GraphicDetail");
        local v87;

        if typeof(Attribute2) == "number" and Attribute2 < 1 then
            local math_floor_ret = math.floor(6 * Attribute2);
            v87 = math.max(1, math_floor_ret);
        else
            v87 = 6;
        end;

        for i = 1, v87 do
            ItemEffects.Emit(53, v85, i * 60 + Random_new_ret:NextNumber(-15, 15), 0);
            local _ = i;
        end;

        local Attribute3 = PlayerGui:GetAttribute("GraphicDetail");
        local v88;

        if typeof(Attribute3) == "number" and Attribute3 < 1 then
            local math_floor_ret = math.floor(4 * Attribute3);
            v88 = math.max(1, math_floor_ret);
        else
            v88 = 4;
        end;

        for i = 1, v88 do
            local v89 = Random_new_ret:NextNumber(-10, 10) * u1;
            local v90 = Random_new_ret:NextNumber(-6, 8) * u1;
            ItemEffects.Emit(8, v85 + Vector3.new(v89, v90, 0), 0, 0.5);
            local _ = i;
        end;
    end,

    cut_splatter = function(p91: number, p92: number) -- Line: 337, Name: cutSplatter
        -- upvalues: TileMath (copy), u1 (copy), PlayerGui (copy), LocalPlayer (copy), ItemEffects (copy), Random_new_ret (copy)
        local v93 = TileMath.GridToWorld(p91, p92) + Vector3.new(0, 0, 1.2) + Vector3.new(0 * u1, 0 * u1, 0);
        local Attribute = PlayerGui:GetAttribute("GraphicDetail");
        local v94;

        if typeof(Attribute) == "number" and Attribute <= 0 then
            v94 = false;
        else
            local Character = LocalPlayer.Character;

            if Character then
                Character = Character.PrimaryPart;
            end;

            v94 = Character == nil and true or (Character.Position - v93).Magnitude <= 120;
        end;

        if not v94 then
            return;
        end;

        ItemEffects.Emit(1, v93, 0, 3);
        local Attribute2 = PlayerGui:GetAttribute("GraphicDetail");
        local v95;

        if typeof(Attribute2) == "number" and Attribute2 < 1 then
            local math_floor_ret = math.floor(8 * Attribute2);
            v95 = math.max(1, math_floor_ret);
        else
            v95 = 8;
        end;

        for i = 1, v95 do
            local v96 = i * 45 + Random_new_ret:NextNumber(-15, 15);
            ItemEffects.Emit(9, v93, v96, 0);
            local _ = i;
        end;

        local Attribute3 = PlayerGui:GetAttribute("GraphicDetail");
        local v97;

        if typeof(Attribute3) == "number" and Attribute3 < 1 then
            local math_floor_ret = math.floor(6 * Attribute3);
            v97 = math.max(1, math_floor_ret);
        else
            v97 = 6;
        end;

        for i = 1, v97 do
            ItemEffects.Emit(238, v93, Random_new_ret:NextNumber(-1, 1), Random_new_ret:NextNumber(-1, -0.2));
            local _ = i;
        end;
    end,

    golden_harvest = function(p98: number, p99: number, p100: any) -- Line: 351, Name: goldenHarvest
        -- upvalues: TileMath (copy), u1 (copy), PlayerGui (copy), LocalPlayer (copy), u2 (ref), GameAudio (copy), Random_new_ret (copy), ItemEffects (copy), spawnGoldenPopup (copy)
        local v101 = TileMath.GridToWorld(p98, p99) + Vector3.new(0, 0, 1.2) + Vector3.new(0 * u1, 0 * u1, 0);
        local Attribute = PlayerGui:GetAttribute("GraphicDetail");
        local v102;

        if typeof(Attribute) == "number" and Attribute <= 0 then
            v102 = false;
        else
            local Character = LocalPlayer.Character;

            if Character then
                Character = Character.PrimaryPart;
            end;

            v102 = Character == nil and true or (Character.Position - v101).Magnitude <= 120;
        end;

        if not v102 then
            return;
        end;

        local os_clock_ret = os.clock();

        if os_clock_ret - u2 >= 0.08 then
            u2 = os_clock_ret;
            GameAudio.Play("TitlePlay", v101, 0.72, 1 + math.random(-4, 8) * 0.015);
        end;

        local Attribute2 = PlayerGui:GetAttribute("GraphicDetail");
        local v103;

        if typeof(Attribute2) == "number" then
            v103 = Attribute2 < 1;
        else
            v103 = false;
        end;

        local v104 = v103 and 3 or 6;
        local v105 = Random_new_ret:NextNumber(0, 360);

        for i = 1, v104 do
            local v106 = v105 + (i - 1) * (360 / v104) + Random_new_ret:NextNumber(-12, 12);
            ItemEffects.Emit(93, v101, v106, Random_new_ret:NextNumber(45, 75));
            local _ = i;
        end;

        for i = 1, v103 and 2 or 4 do
            local v107 = Random_new_ret:NextNumber(-14, 14) * u1;
            local v108 = Random_new_ret:NextNumber(-10, 14) * u1;
            ItemEffects.Emit(18, v101 + Vector3.new(v107, v108, 0), 0, 0);
            local _ = i;
        end;

        for i = 1, v103 and 1 or 2 do
            local v109 = Random_new_ret:NextNumber(-8, 8) * u1;
            local v110 = Random_new_ret:NextNumber(2, 14) * u1;
            ItemEffects.Emit(223, v101 + Vector3.new(v109, v110, 0), 0, 0);
            local _ = i;
        end;

        if not v103 then
            for i = 1, 2 do
                local v111 = Random_new_ret:NextNumber(-10, 10) * u1;
                local v112 = Random_new_ret:NextNumber(-4, 6) * u1;
                ItemEffects.Emit(32, v101 + Vector3.new(v111, v112, 0), 0, 0);
                local _ = i;
            end;
        end;

        spawnGoldenPopup(v101, p100);
    end
};
ConsumableFx.OnClientEvent:Connect(function(p114, p115, p116, p117, p118) -- Line: 408
    -- upvalues: WorldNames (copy), LocalPlayer (copy), u113 (copy)
    if typeof(p114) ~= "string" or p114 ~= WorldNames.Current(LocalPlayer) then
        return;
    end;

    if typeof(p116) ~= "number" or typeof(p117) ~= "number" then
        return;
    end;

    local v119;

    if typeof(p115) == "string" then
        v119 = u113[p115];
    else
        v119 = false;
    end;

    if v119 then
        v119(p116, p117, p118);
    end;
end);
ConsumableUsed.OnClientEvent:Connect(function(p120, p121, p122, p123, p124, p125) -- Line: 415
    -- upvalues: WorldNames (copy), LocalPlayer (copy), puff (copy)
    if typeof(p120) ~= "string" or (p120 ~= WorldNames.Current(LocalPlayer) or p125 ~= nil) then
        return;
    end;

    if typeof(p121) ~= "number" or typeof(p122) ~= "number" then
        return;
    end;

    puff(p121, p122);
end);