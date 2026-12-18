-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local AdventureRules = require(script.Parent.AdventureRules);
local CrackArt = require(script.Parent.CrackArt);
local DigPower = require(script.Parent.DigPower);
local GemDrops = require(script.Parent.GemDrops);
local HatLevels = require(script.Parent.HatLevels);
local Xenonite = require(script.Parent.Xenonite);
local ItemAtlas = require(script.Parent.ItemAtlas);
local ItemSoundMaterials = require(script.Parent.ItemSoundMaterials);
local SeedRules = require(script.Parent.SeedRules);
local TileAnimations = require(script.Parent.TileAnimations);
local TileConfig = require(script.Parent.TileConfig);
local TileIndex = require(script.Parent.TileIndex);
local TileMath = require(script.Parent.TileMath);
local TileSprites = require(script.Parent.TileSprites);
local WorldNames = require(script.Parent.WorldNames);
local u1 = {};
local LocalPlayer = Players.LocalPlayer;
local ActionType = TileConfig.ActionType;
local u2 = {
    [ActionType.FOREGROUND] = true,
    [ActionType.BACKGROUND] = true,
    [ActionType.FOREGROUND_ANIM] = true,
    [ActionType.BACKGROUND_ANIM] = true,
    [ActionType.PLATFORM] = true,
    [ActionType.ICE] = true,
    [ActionType.LAVA] = true
};
local u3 = {
    [1422] = true,
    [2488] = true
};
local u4 = {
    [0] = {
        hit = "TileHit",
        destroy = "TileBreak"
    },
    [1] = {
        hit = "GlassHit",
        destroy = "PunchGlass"
    },
    [2] = {
        hit = "RockHit",
        destroy = "RockBreak"
    },
    [3] = {
        hit = "MetalHit",
        destroy = "MetalBreak"
    }
};
local u5 = {};
local u6 = {};
local u7 = nil;

local function scanAreaLocks(p8) -- Line: 89
    -- upvalues: u7 (ref), u6 (copy), TileIndex (copy), TileConfig (copy)
    u7 = p8;
    table.clear(u6);

    if not p8 then
        return;
    end;

    TileIndex.ForEach(function(p9) -- Line: 93
        -- upvalues: u6 (ref)
        if p9.attributes.AreaCells ~= nil then
            u6[p9] = true;
        end;
    end, p8, TileConfig.Layers.FOREGROUND);
end;

local function trackAreaLock(p10) -- Line: 98
    -- upvalues: u7 (ref), u6 (copy)
    if p10.world ~= u7 then
        return;
    end;

    u6[p10] = p10.alive and p10:GetAttribute("AreaCells") ~= nil and true or nil;
end;

TileIndex.WorldChanged(function(p11) -- Line: 103
    -- upvalues: u7 (ref), u6 (copy), TileIndex (copy), TileConfig (copy)
    u7 = p11;
    table.clear(u6);

    if not p11 then
        return;
    end;

    TileIndex.ForEach(function(p12) -- Line: 93
        -- upvalues: u6 (ref)
        if p12.attributes.AreaCells ~= nil then
            u6[p12] = true;
        end;
    end, p11, TileConfig.Layers.FOREGROUND);
end);
TileIndex.Added(trackAreaLock);
TileIndex.Removed(function(p13) -- Line: 105
    -- upvalues: u6 (copy)
    u6[p13] = nil;
end);
TileIndex.Changed(function(p14, p15) -- Line: 106
    -- upvalues: u7 (ref), u6 (copy)
    if p15 == "AreaCells" then
        if p14.world ~= u7 then
            return;
        end;

        u6[p14] = p14.alive and p14:GetAttribute("AreaCells") ~= nil and true or nil;
    end;
end);

local function keyOf(p16: string, p17: number, p18: number) -- Line: 110
    return `{p16}:{p17}:{p18}`;
end;

function u1.MayBuild(p19: userdata, p20: number, p21: number) -- Line: 116
    -- upvalues: WorldNames (copy), LocalPlayer (copy), TileIndex (copy), u7 (ref), u6 (copy), TileConfig (copy), TileMath (copy)
    if p19:GetAttribute("RiftRoom") ~= nil or (p19:GetAttribute("DinerWorld") ~= nil or (p19:GetAttribute("GloomAttic") ~= nil or (p19:GetAttribute("DungeonWorld") ~= nil or WorldNames.IsDungeon(p19.Name)))) then
        return false;
    end;

    local Attribute = LocalPlayer:GetAttribute("StaffRole");

    if Attribute == "FireflyTeam" or (Attribute == "Moderator" or (LocalPlayer:GetAttribute("IsAdmin") == true or LocalPlayer:GetAttribute("Admin") == true)) then
        return true;
    end;

    local v22 = tostring(LocalPlayer.UserId);
    local v23 = TileIndex.Current();

    if u7 ~= v23 then
        u7 = v23;
        table.clear(u6);

        if v23 then
            TileIndex.ForEach(function(p24) -- Line: 93
                -- upvalues: u6 (ref)
                if p24.attributes.AreaCells ~= nil then
                    u6[p24] = true;
                end;
            end, v23, TileConfig.Layers.FOREGROUND);
        end;
    end;

    local v25 = ";" .. TileMath.TileKey(p20, p21) .. ";";

    for i in pairs(u6) do
        local Attribute2 = i:GetAttribute("AreaCells");

        if i.alive and (typeof(Attribute2) == "string" and string.find(";" .. Attribute2 .. ";", v25, 1, true)) then
            if i:GetAttribute("LockOwnerUserId") == LocalPlayer.UserId then
                return true;
            end;

            if i:GetAttribute("BuildOnly") == true or (i:GetAttribute("AdminsLimited") ~= true or i:GetAttribute("ItemId") ~= TileConfig.BUILDER_LOCK) then
                return i:GetAttribute("Access_" .. v22) == true;
            end;

            return false;
        end;
    end;

    local Attribute2 = p19:GetAttribute("OwnerUserId");

    if typeof(Attribute2) ~= "number" or (Attribute2 == 0 or Attribute2 == LocalPlayer.UserId) then
        return true;
    end;

    if p19:GetAttribute("Access_" .. v22) == true then
        return true;
    end;

    local Attribute3 = p19:GetAttribute("AccessUserIds");
    local v26;

    if typeof(Attribute3) == "string" then
        v26 = string.find("," .. Attribute3 .. ",", "," .. v22 .. ",", 1, true) ~= nil;
    else
        v26 = false;
    end;

    return v26;
end;

local u27 = 0;
local u28 = 0;

local function noteAnswer(p29: number) -- Line: 156
    -- upvalues: u27 (ref), u28 (ref)
    local os_clock_ret = os.clock();
    u27 = math.max(u27 * 0.5 ^ ((os_clock_ret - u28) / 10), p29);
    u28 = os_clock_ret;
end;

local function answerWindow() -- Line: 161
    -- upvalues: LocalPlayer (copy), u27 (ref), u28 (ref)
    local success, result = pcall(LocalPlayer.GetNetworkPing, LocalPlayer);
    local v30 = (not success or typeof(result) ~= "number") and 0.15 or result;
    local v31 = u27 * 0.5 ^ ((os.clock() - u28) / 10);
    local math_max_ret = math.max(v30 * 4 + 0.4, v31 * 2 + 0.3);

    return math.clamp(math_max_ret, 1, 4);
end;

local function shownHits(p32: table) -- Line: 168
    local serverHits = p32.serverHits;

    for _, v in p32.pending do
        serverHits = serverHits + v.power;
    end;

    return math.min(serverHits, p32.maxHits);
end;

local function drawCrack(p33: table) -- Line: 175
    -- upvalues: TileSprites (copy), CrackArt (copy), LocalPlayer (copy)
    local serverHits = p33.serverHits;

    for _, v in p33.pending do
        serverHits = serverHits + v.power;
    end;

    local math_min_ret = math.min(serverHits, p33.maxHits);
    local v34;

    if p33.maxHits > 1 and math_min_ret > 0 then
        v34 = not p33.broken and (#p33.pending > 0 and true or os.clock() - p33.answeredAt < 0.25);
    else
        v34 = false;
    end;

    local crack = p33.crack;

    if not v34 then
        if crack then
            crack:Destroy();
            p33.crack = nil;
        end;

        return;
    end;

    local v35 = TileSprites.Get(p33.part);

    if not (v35 and v35:IsA("GuiBase2d")) then
        return;
    end;

    local v36 = CrackArt.HandOf(LocalPlayer.Character);
    local v37 = CrackArt.Style(v36);

    if not (crack and (crack.Parent == v35 and p33.crackItem == v36)) then
        if crack then
            crack:Destroy();
        end;

        crack = CrackArt.Make(v35, v37, "PredictedCracks", 5);
        p33.crack = crack;
        p33.crackItem = v36;
    end;

    if crack then
        CrackArt.SetStage(crack, v37, CrackArt.Stage(math_min_ret, p33.maxHits));
    end;
end;

local function forget(p38: string) -- Line: 202
    -- upvalues: u5 (copy), TileSprites (copy)
    local v39 = u5[p38];

    if not v39 then
        return;
    end;

    u5[p38] = nil;

    if v39.crack then
        v39.crack:Destroy();
    end;

    if v39.broken then
        TileSprites.SetHidden(v39.part, false);
    end;
end;

local function ripeTree(p40: any, p41: number) -- Line: 211
    -- upvalues: SeedRules (copy)
    local Attribute = p40:GetAttribute("PlantedAt");
    local Attribute2 = p40:GetAttribute("GrowTime");

    if typeof(Attribute) ~= "number" or typeof(Attribute2) ~= "number" then
        return false;
    end;

    local v42;

    if workspace:GetServerTimeNow() - Attribute >= Attribute2 + 1.5 then
        v42 = not SeedRules.Disabled(p41);
    else
        v42 = false;
    end;

    return v42;
end;

local function target(p43: userdata, p44: number, p45: number) -- Line: 220
    -- upvalues: TileConfig (copy), TileIndex (copy), TileSprites (copy), u3 (copy), AdventureRules (copy), ItemAtlas (copy), ripeTree (copy), u1 (copy), u2 (copy), TileAnimations (copy), DigPower (copy), LocalPlayer (copy), GemDrops (copy)
    local FOREGROUND = TileConfig.Layers.FOREGROUND;
    local v46 = TileIndex.At(FOREGROUND, p44, p45);

    if not v46 then
        FOREGROUND = TileConfig.Layers.BACKGROUND;
        v46 = TileIndex.At(FOREGROUND, p44, p45);
    end;

    if not v46 or TileSprites.IsHidden(v46) then
        return nil;
    end;

    local Attribute = v46:GetAttribute("ItemId");

    if typeof(Attribute) ~= "number" or (u3[Attribute] or AdventureRules.IsItem(Attribute)) then
        return nil;
    end;

    local v47 = ItemAtlas[Attribute];
    local Item = TileConfig.GetItem(Attribute);

    if v47 and (Item and (v47.seed and FOREGROUND == TileConfig.Layers.FOREGROUND)) then
        if v46:GetAttribute("extra_type") ~= nil or not ripeTree(v46, Attribute) then
            return nil;
        end;

        if u1.MayBuild(p43, p44, p45) then
            return v46, FOREGROUND, 1, true, true;
        end;

        return nil;
    end;

    if not (v47 and (Item and not (v47.seed or (not u2[v47.kind] or TileConfig.IsLock(Attribute))))) then
        return nil;
    end;

    if (Item.breakHits or 0) <= 0 or v46:GetAttribute("extra_type") ~= nil then
        return nil;
    end;

    if FOREGROUND == TileConfig.Layers.FOREGROUND then
        local v48 = TileAnimations[Attribute] or AdventureRules.Animation(Attribute);

        if v48 and v48.mode ~= "Loop" then
            return nil;
        end;
    end;

    if u1.MayBuild(p43, p44, p45) then
        return v46, FOREGROUND, DigPower.MaxHits(LocalPlayer.Character, Attribute, Item.breakHits), not GemDrops.AutoPickup({
            id = Attribute,
            editableType = Item.editableType,
            itemCategory = Item.itemCategory,
            unobtainable = Item.unobtainable
        });
    end;

    return nil;
end;

function u1.Punch(p49: number, p50: number, p51: boolean?, p52: boolean?) -- Line: 253
    -- upvalues: TileIndex (copy), target (copy), u5 (copy), TileSprites (copy), TileConfig (copy), LocalPlayer (copy), HatLevels (copy), Xenonite (copy), ActionType (copy), ItemSoundMaterials (copy), u4 (copy), drawCrack (copy)
    local v53 = TileIndex.World();

    if not v53 then
        return nil;
    end;

    local v54, v55, v56, v57, v58 = target(v53, p49, p50);

    if not (v54 and (v55 and v56)) then
        return nil;
    end;

    local v59 = `{v55}:{p49}:{p50}`;
    local os_clock_ret = os.clock();
    local v60 = u5[v59];

    if v60 and v60.part ~= v54 then
        local v61 = u5[v59];

        if v61 then
            u5[v59] = nil;

            if v61.crack then
                v61.crack:Destroy();
            end;

            if v61.broken then
                TileSprites.SetHidden(v61.part, false);
                v60 = nil;
            else
                v60 = nil;
            end;
        else
            v60 = nil;
        end;
    end;

    if not v60 then
        v60 = {
            serverHits = 0,
            answeredAt = (-1 / 0),
            broken = false,
            crack = nil,
            crackItem = 0,
            part = v54,
            layer = v55,
            maxHits = v56,
            pending = {},
            lastActivity = os_clock_ret
        };
        u5[v59] = v60;
    end;

    if os_clock_ret - v60.lastActivity > TileConfig.DAMAGE_RESET_TIME and #v60.pending == 0 then
        v60.serverHits = 0;
    end;

    v60.maxHits = v56;
    v60.lastActivity = os_clock_ret;
    local Attribute = v54:GetAttribute("ItemId");
    local v62 = 1;
    local Attribute2 = LocalPlayer:GetAttribute("WinterHat");
    local Character = LocalPlayer.Character;

    if not (p52 or (v58 or not (v57 and (v55 == TileConfig.Layers.FOREGROUND and (typeof(Attribute2) == "number" and (Character and (HatLevels.LevelOfItem(Character:GetAttribute("HatId")) == Attribute2 and (not Xenonite.HasFlag(Xenonite.Flags(Character), "BLOCK_POWERUPS") and Xenonite.Apply(Character, "STRONG_PUNCH", true))))))))) then
        local Item = TileConfig.GetItem(Attribute);

        if Item and (Item.actionType == ActionType.FOREGROUND and (Item.solid and not Item.unobtainable)) then
            local v63 = Item.editableType or 0;
            local bit32_bor_ret = bit32.bor(TileConfig.EditType.WRENCHABLE, TileConfig.EditType.PERMANENT, TileConfig.EditType.WORLD_LOCK);

            if bit32.band(v63, bit32_bor_ret) == 0 and bit32.band(Item.itemCategory or 0, TileConfig.EditCategory.MOD) == 0 then
                v62 = HatLevels.PunchPower(Attribute2, v56);
            end;
        end;
    end;

    table.insert(v60.pending, {
        at = os_clock_ret,
        power = v62
    });
    local v64 = u4[(string.byte(ItemSoundMaterials, Attribute + 1) or 48) - 48] or u4[0];

    if not v57 then
        drawCrack(v60);

        return {
            kind = "hit",
            cue = v64.hit,
            x = p49,
            y = p50,
            layer = v55
        };
    end;

    if not p51 then
        local serverHits = v60.serverHits;

        for _, v in v60.pending do
            serverHits = serverHits + v.power;
        end;

        if v56 > math.min(serverHits, v60.maxHits) then
            drawCrack(v60);

            return {
                kind = "hit",
                cue = v64.hit,
                x = p49,
                y = p50,
                layer = v55
            };
        end;
    end;

    v60.broken = true;
    drawCrack(v60);
    TileSprites.SetHidden(v54, true);

    return {
        kind = "break",
        cue = v58 and "Harvest" or v64.destroy,
        x = p49,
        y = p50,
        layer = v55
    };
end;

function u1.Damaged(p65: number, p66: number, p67: string, p68: number, p69: number) -- Line: 308
    -- upvalues: u5 (copy), u27 (ref), u28 (ref), TileSprites (copy), drawCrack (copy)
    local v70 = u5[`{p67}:{p65}:{p66}`];

    if not v70 then
        return false;
    end;

    v70.serverHits = p68;

    if p69 > 0 then
        v70.maxHits = p69;
    end;

    v70.answeredAt = os.clock();
    local v71 = #v70.pending > 0;
    local v72 = v71 and table.remove(v70.pending, 1);

    if v72 then
        local v73 = v70.answeredAt - v72.at;
        local os_clock_ret = os.clock();
        u27 = math.max(u27 * 0.5 ^ ((os_clock_ret - u28) / 10), v73);
        u28 = os_clock_ret;
    end;

    if v70.broken and #v70.pending == 0 then
        v70.broken = false;
        TileSprites.SetHidden(v70.part, false);
    end;

    drawCrack(v70);

    return v71;
end;

function u1.Destroyed(p74: number, p75: number, p76: string) -- Line: 329
    -- upvalues: u5 (copy), u27 (ref), u28 (ref), TileSprites (copy)
    local v77 = `{p76}:{p74}:{p75}`;
    local u78 = u5[v77];

    if not u78 then
        return false;
    end;

    local v79 = #u78.pending > 0;

    if v79 then
        local v80 = os.clock() - u78.pending[1].at;
        local os_clock_ret = os.clock();
        u27 = math.max(u27 * 0.5 ^ ((os_clock_ret - u28) / 10), v80);
        u28 = os_clock_ret;
    end;

    u5[v77] = nil;

    if u78.crack then
        u78.crack:Destroy();
    end;

    if u78.broken then
        task.delay(1, function() -- Line: 340
            -- upvalues: TileSprites (ref), u78 (copy)
            TileSprites.SetHidden(u78.part, false);
        end);
    end;

    return v79;
end;

local u81 = 0;

function u1.Step() -- Line: 347
    -- upvalues: u81 (ref), u5 (copy), answerWindow (copy), TileSprites (copy), drawCrack (copy), TileConfig (copy)
    local os_clock_ret = os.clock();

    if os_clock_ret < u81 or next(u5) == nil then
        return;
    end;

    u81 = os_clock_ret + 0.1;
    local v82 = answerWindow();

    for i, v in pairs(u5) do
        if v.part.alive then
            local pending = v.pending;
            local v83 = i;
            local v84 = v;

            while pending[1] and v82 < os_clock_ret - pending[1].at do
                table.remove(pending, 1);
            end;

            if v84.broken and #pending == 0 then
                v84.broken = false;
                TileSprites.SetHidden(v84.part, false);
            end;

            drawCrack(v84);

            if #pending == 0 and os_clock_ret - v84.lastActivity > TileConfig.DAMAGE_RESET_TIME then
                local v85 = u5[v83];

                if v85 then
                    u5[v83] = nil;

                    if v85.crack then
                        v85.crack:Destroy();
                    end;

                    if v85.broken then
                        TileSprites.SetHidden(v85.part, false);
                    end;
                end;
            end;
        else
            local v86 = u5[i];

            if v86 then
                u5[i] = nil;

                if v86.crack then
                    v86.crack:Destroy();
                end;

                if v86.broken then
                    TileSprites.SetHidden(v86.part, false);
                end;
            end;
        end;
    end;
end;

return u1;