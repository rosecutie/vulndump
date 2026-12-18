-- Decompiled with Potassium's decompiler.

local HttpService = game:GetService("HttpService");
local Players = game:GetService("Players");
local u1 = game:GetService("RunService"):IsStudio();
local PetBattleConfig = require(script.Parent.PetBattleConfig);
local PetSprites = require(script.Parent.PetSprites);
local TileConfig = require(script.Parent.TileConfig);
local WorldNames = require(script.Parent.WorldNames);
local Xenonite = require(script.Parent.Xenonite);
local Zombie = require(script.Parent.Zombie);
local u2 = {
    FETCH = false,
    FETCH_TILES = 2,
    REACH_TILES = 1,
    FAR_PUNCH_5STAR = 3,
    SAM_PUNCH_REACH = 8,
    OUT = "PetCompanionOut",
    NAME = "PetCompanionName",
    DUNGEON_PET = "DungeonPetId",
    DUNGEON_PET_NAME = "DungeonPetName",
    FAR_PLACE = table.freeze({
        [17000] = 3
    }),
    PLACE_REACH = table.freeze({
        [17102] = 4
    }),
    METEORIC_PET_ID = 17106,
    METEORIC_RANGE = 4,
    METEORIC_RADIUS = 2,
    METEORIC_COOLDOWN = 10
};
local LEASH = PetBattleConfig.ITEMS.LEASH;
local u3 = {};
local u4 = 0;

local function firstOf(p5) -- Line: 67
    -- upvalues: u3 (copy), u4 (ref), HttpService (copy), PetBattleConfig (copy)
    if typeof(p5) ~= "string" or p5 == "" then
        return nil;
    end;

    local v6 = u3[p5];

    if v6 ~= nil then
        return v6 or nil;
    end;

    u4 = u4 + 1;

    if u4 > 256 then
        table.clear(u3);
        u4 = 1;
    end;

    local success, result = pcall(HttpService.JSONDecode, HttpService, p5);
    local v7;

    if success and typeof(result) == "table" then
        v7 = result[1];
    else
        v7 = nil;
    end;

    local v8 = typeof(v7) == "table" and (typeof(v7.id) == "number" and PetBattleConfig.IsBattlePet(v7.id)) and {
        id = v7.id,
        name = typeof(v7.name) ~= "string" and "" or v7.name
    } or nil;
    u3[p5] = v8 or false;

    return v8;
end;

function u2.First(p9: userdata) -- Line: 87
    -- upvalues: firstOf (copy)
    local v10 = firstOf(p9:GetAttribute("PetLeash"));

    if v10 then
        return v10.id, v10.name;
    end;

    return nil, nil;
end;

function u2.Of(p11: userdata?) -- Line: 95
    -- upvalues: Zombie (copy), Players (copy), PetBattleConfig (copy), u2 (copy), u1 (copy), firstOf (copy), LEASH (copy), PetSprites (copy)
    if not p11 or Zombie.Is(p11) then
        return nil, nil;
    end;

    local PlayerFromCharacter = Players:GetPlayerFromCharacter(p11);

    if not PlayerFromCharacter then
        return nil, nil;
    end;

    local v12 = Zombie.RiftHand(p11);

    if v12 ~= nil then
        if v12 <= 0 or not PetBattleConfig.IsBattlePet(v12) then
            return nil, nil;
        end;

        local Attribute = p11:GetAttribute(Zombie.RIFT_HAND_NAME);

        return v12, typeof(Attribute) ~= "string" and "" or Attribute;
    end;

    local Attribute = p11:GetAttribute(u2.DUNGEON_PET);

    if typeof(Attribute) == "number" and (Attribute > 0 and PetBattleConfig.IsBattlePet(Attribute)) then
        local Attribute2 = p11:GetAttribute(u2.DUNGEON_PET_NAME);

        return Attribute, typeof(Attribute2) ~= "string" and "" or Attribute2;
    end;

    if u1 and p11:GetAttribute("VesperFlightPreview") == true then
        return 17116, "Vesper";
    end;

    if u1 and p11:GetAttribute("LunaraHopPreview") == true then
        return 17114, "Lunara";
    end;

    if u1 and p11:GetAttribute("PolluxFlightPreview") == true then
        return 17112, "Pollux";
    end;

    local Attribute2 = p11:GetAttribute("HandId");
    local v13 = firstOf(PlayerFromCharacter:GetAttribute("PetLeash"));

    if Attribute2 == LEASH and v13 then
        return v13.id, v13.name;
    end;

    local v14;

    if typeof(Attribute2) == "number" then
        v14 = PetSprites[Attribute2] ~= nil;
    else
        v14 = false;
    end;

    if v14 then
        return nil, nil;
    end;

    local Attribute3 = PlayerFromCharacter:GetAttribute(u2.OUT);

    if typeof(Attribute3) ~= "number" or not PetBattleConfig.IsBattlePet(Attribute3) then
        return nil, nil;
    end;

    local Attribute4 = PlayerFromCharacter:GetAttribute(u2.NAME);

    if typeof(Attribute4) == "string" and Attribute4 ~= "" then
        return Attribute3, Attribute4;
    end;

    if v13 and v13.id == Attribute3 then
        return Attribute3, v13.name;
    end;

    return Attribute3, "";
end;

function u2.Tag(p15: number, p16: string?) -- Line: 135
    -- upvalues: PetBattleConfig (copy)
    local Pet = PetBattleConfig.GetPet(p15);

    if p16 and (p16 ~= "" and (not Pet or p16 ~= Pet.name)) then
        return p16;
    end;

    return nil;
end;

function u2.Reach(p17: userdata?) -- Line: 142
    -- upvalues: u2 (copy), PetBattleConfig (copy)
    local v18 = u2.Of(p17);

    return (not v18 or PetBattleConfig.Rarity(v18) < 5) and 0 or u2.REACH_TILES;
end;

local function buildingWorld(p19: userdata?) -- Line: 147
    -- upvalues: u2 (copy), WorldNames (copy)
    if not p19 or p19:GetAttribute(u2.DUNGEON_PET) ~= nil then
        return false;
    end;

    local Attribute = p19:GetAttribute("WorldName");
    local v20 = WorldNames.Valid(Attribute) and not (WorldNames.IsPocket(Attribute) or WorldNames.IsEventWorld(Attribute)) and not table.find(WorldNames.Hubs, Attribute);

    return v20;
end;

function u2.PunchReach(p21: userdata?, p22: boolean?) -- Line: 156
    -- upvalues: u2 (copy), buildingWorld (copy), Xenonite (copy), TileConfig (copy), PetBattleConfig (copy)
    local v23 = u2.Of(p21);

    if not v23 then
        return 0;
    end;

    if v23 == u2.METEORIC_PET_ID then
        return u2.SAM_PUNCH_REACH;
    end;

    if v23 == 17112 and (not p22 and (buildingWorld(p21) and Xenonite.Apply(p21, "LONG_PUNCH", true))) then
        return 7 - TileConfig.PLACE_REACH_TILES;
    end;

    return PetBattleConfig.Rarity(v23) < 5 and 0 or u2.REACH_TILES;
end;

function u2.FarPunch(p24: userdata?) -- Line: 167
    -- upvalues: u2 (copy), buildingWorld (copy), Xenonite (copy), PetBattleConfig (copy)
    local v25 = u2.Of(p24);

    return v25 == 17116 and (buildingWorld(p24) and Xenonite.Apply(p24, "LONG_PUNCH", true)) and 4 or ((v25 == nil or (v25 == u2.METEORIC_PET_ID or PetBattleConfig.Rarity(v25) < 5)) and 0 or u2.FAR_PUNCH_5STAR);
end;

function u2.PlaceReach(p26: userdata?) -- Line: 179
    -- upvalues: u2 (copy), buildingWorld (copy), TileConfig (copy), PetBattleConfig (copy)
    local v27 = u2.Of(p26);

    if not v27 then
        return 0;
    end;

    if v27 == 17112 and buildingWorld(p26) then
        return 7 - TileConfig.PLACE_REACH_TILES;
    end;

    return u2.PLACE_REACH[v27] or (PetBattleConfig.Rarity(v27) < 5 and 0 or u2.REACH_TILES);
end;

function u2.FarPlace(p28: userdata?) -- Line: 189
    -- upvalues: u2 (copy)
    local v29 = u2.Of(p28);

    return v29 and (u2.FAR_PLACE[v29] or 0) or 0;
end;

function u2.HasMeteoricStrike(p30: userdata?) -- Line: 195
    -- upvalues: u2 (copy)
    return u2.Of(p30) == u2.METEORIC_PET_ID;
end;

function u2.Perks(p31: number) -- Line: 200
    -- upvalues: PetBattleConfig (copy), u2 (copy), TileConfig (copy)
    if PetBattleConfig.Rarity(p31) < 5 then
        return "walks beside you anywhere in the world (no Battle Leash needed)";
    end;

    if p31 == u2.METEORIC_PET_ID then
        local v32 = u2.METEORIC_RADIUS * 2 + 1;

        return string.format("walks beside you anywhere, grants %d-tile robot punch range and +%d build reach, casts Order: Meteoric Strike (%dx%d blast, %ds cooldown; upgraded to 7x7 on 6s cooldown at R6; tap Fyrefly, use the Fyrefly shortcut, or press [R] on PC), and includes Magplant Auto-Place at R0 (fast 2.0 Energy/block food drain at R0, expanded 250 Energy tank and 8 marks at R1, Unlimited zero-fuel Perpetual Core at R2+, and 3x Parallel Sovereign Overdrive at R6)", TileConfig.PLACE_REACH_TILES + u2.SAM_PUNCH_REACH, u2.REACH_TILES, v32, v32, u2.METEORIC_COOLDOWN);
    end;

    if p31 == 17116 then
        return string.format(
            "flies beside you. Echo Reach extends Far Punch to %d tiles in regular building worlds. Includes +1 punch and build reach.",
            4
        );
    end;

    if p31 == 17114 then
        return "hops beside you. In building worlds, Moonward saves you from a fatal spike or lava hit and protects you for 3s. Recharges in 30s. Includes 3-tile Far Punch and +1 punch and build reach.";
    end;

    if p31 == 17112 then
        return string.format("flies beside you. Eclipse Reach lets you place and punch blocks up to %d tiles away in regular worlds. Nearby punches keep %d-tile Far Punch. Player reach stays at +1.", 7, u2.FAR_PUNCH_5STAR);
    end;

    if p31 == 17110 then
        return "gives 3-tile Far Punch and +1 punch and build reach. In building worlds, use Tools for ice steps, hold Jump to hover or Down to descend. Ice Cake catches deep falls and shields one lethal hazard every 20s.";
    end;

    local v33 = u2.FAR_PLACE[p31];
    local v34 = u2.PLACE_REACH[p31];
    local v35 = not u2.FETCH and "" or string.format(", auto-fetches drops within %d tiles", u2.FETCH_TILES);

    if v34 then
        return string.format("walks beside you anywhere, grants %d-tile Far Punch and +%d tile of punch reach%s, and extends single-block build reach to %d tiles", u2.FAR_PUNCH_5STAR, u2.REACH_TILES, v35, TileConfig.PLACE_REACH_TILES + v34);
    end;

    if v33 then
        return string.format("walks beside you anywhere, grants %d-tile Far Punch and +%d tile of punch and build reach%s, and places %d blocks in a row (Far Place)", u2.FAR_PUNCH_5STAR, u2.REACH_TILES, v35, v33);
    end;

    return string.format("walks beside you anywhere, grants %d-tile Far Punch, and adds +%d tile of punch and build reach%s", u2.FAR_PUNCH_5STAR, u2.REACH_TILES, v35);
end;

return u2;