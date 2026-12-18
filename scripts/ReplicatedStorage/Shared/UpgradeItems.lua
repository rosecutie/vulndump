-- Decompiled with Potassium's decompiler.

local script_Parent = script.Parent;
local BannerConfig = require(script_Parent.BannerConfig);
local BowLevels = require(script_Parent.BowLevels);
local HatLevels = require(script_Parent.HatLevels);
local u1 = {
    PRISM_ITEM = 17280
};

local function starPunch(p2: number) -- Line: 52
    -- upvalues: HatLevels (copy)
    return {
        sheet = "maestro_bits.png",
        tag = "Star Punch",
        desc = "Wear the hat and punch an ordinary solid block in a building world. Only the block you target gets the bonus.",
        name = HatLevels.PunchLabel(p2),
        at = Vector2.zero,
        size = Vector2.new(24, 24)
    };
end;

local v3 = {
    table.freeze({
        key = "bow",
        name = "Demiurge\'s Bow",
        materialName = "Starfall Prism",
        materialShort = "Prisms",
        materialHint = "Standard Ranked Boss clears (2-14 guaranteed by rank) or Chill Play mobs (3%-18% by Diff/Corr)",
        currencyName = "Explore Credits",
        showcase = "BowShowcase",
        ids = BowLevels.IDS,
        levels = BowLevels.LEVELS,
        material = u1.PRISM_ITEM,
        currency = BowLevels.CURRENCY,
        currencyItem = BannerConfig.ITEM_EXPLORE_CREDIT,
        ability = {
            kind = "resonance",
            name = "Crystal Resonance",
            seconds = 30,
            desc = "your bow draws faster and every shot hits twice (Lv.5 full draw adds cross splash)",
            chance = { 0.08, 0.11, 0.14, 0.17, 0.2 }
        },
        unlocks = {
            {
                {
                    name = "2-tile shot & Enhanced Dig",
                    sheet = "heartbow_plain.png",
                    tag = "Overworld",
                    desc = "Charged arrow pierces 2 tiles in a line and activates Enhanced Digging for faster block breaking.",
                    at = Vector2.new(0, 0),
                    size = Vector2.new(72, 172)
                },
                {
                    name = "1.2s draw & 8% Resonance",
                    sheet = "heartbow_fx.png",
                    tag = "Passive",
                    desc = "Full draw charges in 1.20s (0.80x speed). Each block break has an 8% chance to trigger 30s Crystal Resonance (faster draw and double hits).",
                    at = Vector2.new(142, 206),
                    size = Vector2.new(36, 36)
                },
                {
                    name = "Double jump",
                    sheet = "heartbow_wings.png",
                    tag = "Overworld",
                    desc = "Grants a mid-air second jump whenever Demiurge\'s Bow is equipped.",
                    at = Vector2.new(64, 64),
                    size = Vector2.new(64, 64)
                }
            },
            {
                {
                    name = "E1: 3-tile shot & +3 draw",
                    sheet = "heartbow_arrow.png",
                    tag = "Overworld",
                    desc = "Extends piercing shot range to 3 tiles and boosts Stage-3 full draw to +3 bonus hits.",
                    at = Vector2.new(0, 0),
                    size = Vector2.new(96, 24)
                },
                {
                    name = "E1: Dungeon 3-foe pierce",
                    sheet = "heartbow.png",
                    tag = "Dungeon",
                    desc = "In Dungeons, arrows pierce up to 3 enemies (+1 pierce) and Hit-3 gains a wider shield-piercing AoE burst.",
                    at = Vector2.new(0, 0),
                    size = Vector2.new(72, 172)
                },
                {
                    name = "Aurora & Bowstring",
                    sheet = "heartbow.png",
                    string = true,
                    tag = "Visual",
                    desc = "Adds animated crystal aurora ribbons along the bow limbs and a pink bowstring while drawing.",
                    at = Vector2.new(0, 0),
                    size = Vector2.new(72, 172)
                },
                {
                    name = "Walk trail",
                    sheet = "heartbow_fx.png",
                    tag = "Visual",
                    desc = "Leaves shimmering starlight sparkles behind your boots while walking.",
                    at = Vector2.new(152, 152),
                    size = Vector2.new(16, 16)
                }
            },
            {
                {
                    name = "E2: 3-hit cap & -15% draw",
                    sheet = "heartbow_fx.png",
                    tag = "Overworld",
                    desc = "Caps normal mining hits at 3 and cuts draw time by 15% (1.02s full draw, 14% Crystal Resonance). Also adds crystal cracks on blocks.",
                    at = Vector2.new(96, 64),
                    size = Vector2.new(32, 32)
                },
                {
                    name = "E2: +1 Starfall arrow & Wings",
                    sheet = "heartbow_wings.png",
                    tag = "Dungeon / Visual",
                    desc = "Fires +1 extra Starfall of Origin arrow per target in Dungeons and unfolds animated pink crystal wings on double jump.",
                    at = Vector2.new(0, 0),
                    size = Vector2.new(64, 64)
                }
            },
            {
                {
                    name = "E3: 4-tile 1-hit full draw",
                    sheet = "heartbow_arrow.png",
                    tag = "Overworld",
                    desc = "Piercing shot reaches 4 tiles and Stage-3 full draw breaks non-lock, non-machine blocks along the line in 1 hit (17% Resonance).",
                    at = Vector2.new(16, 0),
                    size = Vector2.new(72, 24)
                },
                {
                    name = "E3: Crit CD refund & Impact",
                    sheet = "heartbow_fx.png",
                    tag = "Dungeon / Visual",
                    desc = "In Dungeons, Hit-3 gets +15% CRIT DMG and crits reduce Starfall cooldown by 0.5s. Adds aurora arrow trail and crystal impact bursts.",
                    at = Vector2.new(448, 320),
                    size = Vector2.new(64, 64)
                },
                {
                    name = "Feathers",
                    sheet = "heartbow_bits.png",
                    tag = "Visual",
                    desc = "Sheds floating crystal feathers whenever you jump.",
                    at = Vector2.new(2, 36),
                    size = Vector2.new(12, 9)
                }
            },
            {
                {
                    name = "E4: 2-hit cap & Cross splash",
                    sheet = "heartbow_fx.png",
                    tag = "Overworld",
                    desc = "Caps normal mining hits at 2 with 0.90s draw (25% faster, 20% Resonance). Resonant full draw adds a 4-way cardinal cross splash and orbiting hearts.",
                    at = Vector2.new(256, 256),
                    size = Vector2.new(64, 64)
                },
                {
                    name = "E4: Starfall heal +20% DMG",
                    sheet = "heartbow_fx.png",
                    tag = "Dungeon",
                    desc = "Starfall of Origin deals +20% pierce DMG, gains +50% CRIT rate, and heals 8% Max HP on cast.",
                    at = Vector2.new(280, 152),
                    size = Vector2.new(16, 16)
                }
            }
        }
    }),
    table.freeze({
        key = "maestro",
        name = "TrailBlaze Hat",
        materialName = "TrailBlaze Hat",
        materialShort = "Spare hats",
        materialHint = "Use a spare Lv.1 hat",
        accentHex = "#ffdf80",
        currencyName = "Explore Credits",
        ids = HatLevels.IDS,
        levels = HatLevels.LEVELS,
        material = HatLevels.ITEM,
        barColor = Color3.fromRGB(255, 223, 128),
        currency = BowLevels.CURRENCY,
        currencyItem = BannerConfig.ITEM_EXPLORE_CREDIT,
        battle = {
            chance = { 0, 0, 0, 0, 0, 0.25 },
            mult = { 0, 0, 0, 0, 0, 0.35 }
        },
        unlocks = {
            {
                starPunch(1),
                {
                    name = "Hat toss",
                    sheet = "maestro_throw.png",
                    tag = "Visual",
                    desc = "Tosses the TrailBlaze Hat at punched blocks while its feather sways idle on your head.",
                    at = Vector2.new(0, 0),
                    size = Vector2.new(92, 92)
                },
                {
                    name = "Star burst",
                    sheet = "maestro_burst.png",
                    tag = "Visual",
                    desc = "Triggers a star burst impact effect when your tossed hat hits a block.",
                    at = Vector2.new(224, 0),
                    size = Vector2.new(112, 112)
                },
                {
                    name = "Optional punch area",
                    sheet = "maestro_hat.png",
                    tag = "Overworld",
                    desc = "Open Tools in a building world to limit your punches to a 10 x 10 area.",
                    at = Vector2.new(0, 0),
                    size = Vector2.new(66, 58)
                }
            },
            {
                starPunch(2),
                {
                    name = "Gold cracks",
                    sheet = "maestro_crack.png",
                    tag = "Visual",
                    desc = "Replaces standard block damage cracks with glowing gold star fractures.",
                    at = Vector2.new(144, 0),
                    size = Vector2.new(48, 48)
                },
                {
                    name = "Star pop",
                    sheet = "maestro_bits.png",
                    tag = "Visual",
                    desc = "Scatters mini stars and gold glitter whenever a block breaks.",
                    at = Vector2.new(0, 24),
                    size = Vector2.new(24, 24)
                },
                {
                    name = "Block filter",
                    sheet = "maestro_hat.png",
                    tag = "Overworld",
                    desc = "Pick a foreground block to protect every other block type.",
                    at = Vector2.new(0, 0),
                    size = Vector2.new(66, 58)
                }
            },
            {
                starPunch(3),
                {
                    name = "Afterimages",
                    sheet = "maestro_throw.png",
                    tag = "Visual",
                    desc = "Leaves trailing golden afterimages behind the flying hat.",
                    at = Vector2.new(92, 0),
                    size = Vector2.new(92, 92)
                },
                {
                    name = "Blueprint",
                    sheet = "maestro_hat.png",
                    tag = "Overworld",
                    desc = "Save a 20 x 20 foreground layout and project it as a building guide.",
                    at = Vector2.new(0, 0),
                    size = Vector2.new(66, 58)
                }
            },
            {
                starPunch(4),
                {
                    name = "Full star burst",
                    sheet = "maestro_burst.png",
                    tag = "Visual",
                    desc = "Upgrades block impacts to the full black-and-gold star burst explosion.",
                    at = Vector2.new(560, 0),
                    size = Vector2.new(112, 112)
                },
                {
                    name = "Mirror preview",
                    sheet = "maestro_hat.png",
                    tag = "Overworld",
                    desc = "Choose a vertical axis to reflect a live preview of the selected area.",
                    at = Vector2.new(0, 0),
                    size = Vector2.new(66, 58)
                }
            },
            {
                starPunch(5),
                {
                    name = "Gold glint",
                    sheet = "maestro_hat.png",
                    tag = "Visual",
                    desc = "Adds a sweeping golden light glint across the worn hat\'s trims.",
                    at = Vector2.new(198, 0),
                    size = Vector2.new(66, 58)
                },
                {
                    name = "Three blueprints",
                    sheet = "maestro_hat.png",
                    tag = "Overworld",
                    desc = "Save three layouts and select up to 30 x 30 tiles.",
                    at = Vector2.new(0, 0),
                    size = Vector2.new(66, 58)
                }
            },
            {
                starPunch(6),
                {
                    name = "Return to mark",
                    sheet = "maestro_hat.png",
                    tag = "Overworld",
                    desc = "Select up to 50 x 50 tiles. Mark a safe spot in your own world to return to it.",
                    at = Vector2.new(0, 0),
                    size = Vector2.new(66, 58)
                },
                {
                    name = "Maestro\'s Encore (Battle Pets)",
                    sheet = "maestro_burst.png",
                    tag = "Battle Pets",
                    desc = "While worn in Battle Pets, each pet attack has a 25% chance to trigger an AoE follow-up dealing 0.35x ATK to every enemy.",
                    at = Vector2.new(336, 0),
                    size = Vector2.new(112, 112)
                }
            }
        }
    }),
    table.freeze({
        key = "azure_phoenix",
        name = "Azure Phoenix Wings",
        material = 17286,
        materialName = "Astral Rebirth Crest",
        materialShort = "Crests",
        materialHint = "Requires 1x Astral Rebirth Crest to awaken Phoenix Morph",
        currencyName = "Explore Credits",
        accentHex = "#6be4ff",
        ids = { 17290, 17282 },
        levels = { {
                copies = 0,
                cost = 0
            }, {
                copies = 1,
                cost = 0
            } },
        currency = BowLevels.CURRENCY,
        currencyItem = BannerConfig.ITEM_EXPLORE_CREDIT,
        barColor = Color3.fromRGB(72, 198, 255),
        buttonColor = Color3.fromRGB(255, 214, 92),
        unlocks = {
            {
                {
                    name = "Animated Starlight Wings",
                    sheet = "azure_phoenix_wings_icon.png",
                    tag = "Back / Visual",
                    desc = "Equips animated Azure Phoenix Wings with feather & starlight burst trails.",
                    at = Vector2.new(0, 0),
                    size = Vector2.new(32, 32)
                },
                {
                    name = "Double Jump & Glide",
                    sheet = "azure_phoenix_wings_particles.png",
                    tag = "Movement",
                    desc = "Grants Double Jump and aerial Glide while worn.",
                    at = Vector2.new(240, 0),
                    size = Vector2.new(48, 48)
                }
            },
            {
                {
                    name = "Azure Phoenix Morph (Flight & Triple Jump)",
                    sheet = "azure_phoenix_upgrade_icon.png",
                    tag = "Morph Awakening",
                    desc = "Unlocks the Menu Morph button: seals inside an astral wing cocoon and detonates into the full Azure Phoenix with Triple Jump and Flight.",
                    at = Vector2.new(0, 0),
                    size = Vector2.new(32, 32)
                },
                {
                    name = "Comet Breath & Constellation Cracks",
                    sheet = "azure_phoenix_attack_fx.png",
                    tag = "Combat",
                    desc = "While morphed, fires roaring astral Comet Breath projectiles and leaves Constellation Cracks on hit blocks.",
                    at = Vector2.new(192, 128),
                    size = Vector2.new(64, 64)
                },
                {
                    name = "Astral Nova Shatter",
                    sheet = "azure_phoenix_attack_fx.png",
                    tag = "Combat",
                    desc = "Broken blocks shatter in an Astral Nova burst with scattered feathers and stars.",
                    at = Vector2.new(128, 256),
                    size = Vector2.new(64, 64)
                }
            }
        }
    }),
    table.freeze({
        key = "solar_phoenix",
        name = "Solar Phoenix Wings",
        material = 17288,
        materialName = "Solar Rebirth Crest",
        materialShort = "Crests",
        materialHint = "Great Harvest Bonfire Stage 5 Exchange (unlocks after buying Solar Phoenix Wings)",
        currencyName = "Explore Credits",
        accentHex = "#ff9d3b",
        ids = { 17292, 17284 },
        levels = { {
                copies = 0,
                cost = 0
            }, {
                copies = 1,
                cost = 0
            } },
        currency = BowLevels.CURRENCY,
        currencyItem = BannerConfig.ITEM_EXPLORE_CREDIT,
        barColor = Color3.fromRGB(255, 126, 38),
        buttonColor = Color3.fromRGB(255, 209, 29),
        unlocks = {
            {
                {
                    name = "Animated Solar Flame Wings",
                    sheet = "solar_phoenix_wings_icon.png",
                    tag = "Back / Visual",
                    desc = "Equips animated Solar Phoenix Wings with golden ember & feather burst trails.",
                    at = Vector2.new(0, 0),
                    size = Vector2.new(32, 32)
                },
                {
                    name = "Double Jump & Glide",
                    sheet = "solar_phoenix_wings_particles.png",
                    tag = "Movement",
                    desc = "Grants Double Jump and aerial Glide while worn.",
                    at = Vector2.new(240, 0),
                    size = Vector2.new(48, 48)
                }
            },
            {
                {
                    name = "Solar Phoenix Morph (Flight & Triple Jump)",
                    sheet = "solar_phoenix_upgrade_icon.png",
                    tag = "Morph Awakening",
                    desc = "Unlocks the Menu Morph button: seals inside a molten wing cocoon and detonates into the full Solar Phoenix with Triple Jump and Flight.",
                    at = Vector2.new(0, 0),
                    size = Vector2.new(32, 32)
                },
                {
                    name = "Solar Comet Breath & Molten Cracks",
                    sheet = "solar_phoenix_attack_fx.png",
                    tag = "Combat",
                    desc = "While morphed, unleashes blazing Solar Comet Breath projectiles and sears Molten Magma Cracks into blocks.",
                    at = Vector2.new(192, 128),
                    size = Vector2.new(64, 64)
                },
                {
                    name = "Rebirth Nova Shatter",
                    sheet = "solar_phoenix_attack_fx.png",
                    tag = "Combat",
                    desc = "Broken blocks shatter in a Rebirth Nova burst with embers and Phoenix feathers.",
                    at = Vector2.new(128, 256),
                    size = Vector2.new(64, 64)
                }
            }
        }
    })
};

if require(script_Parent.FireflyRelease).Enabled then
    local FireflySwordLevels = require(script_Parent.FireflySwordLevels);

    local function perk(p4: string, p5: number, p6: number) -- Line: 257
        return {
            sheet = "battle_vfx_anim.png",
            tag = "Dungeon",
            name = p4,
            at = Vector2.new(p6 * 64, p5 * 64),
            size = Vector2.new(64, 64),
            desc = p4
        };
    end;

    local table_freeze = table.freeze;
    local v7 = {
        key = "firefly",
        name = "Firefly\'s Sword",
        materialName = "Firefly\'s Sword E0",
        materialShort = "Spare E0",
        materialHint = "Use an extra E0 sword",
        currencyName = "Explore Credits",
        accentHex = "#80ffda",
        ids = FireflySwordLevels.IDS,
        levels = FireflySwordLevels.LEVELS,
        material = FireflySwordLevels.ITEM,
        currency = BowLevels.CURRENCY,
        currencyItem = BannerConfig.ITEM_EXPLORE_CREDIT,
        barColor = Color3.fromRGB(105, 246, 203),
        buttonColor = Color3.fromRGB(128, 255, 218),
        unlocks = {
            { perk("Sweep hits three times", 6, 1), perk("100 Heat activates SAM for 12s", 7, 4), (perk("Three Meteor Dive charges", 7, 0)) },
            { perk("Ignore 25% of enemy DEF", 6, 2), (perk("+30% Break Effect", 7, 4)) },
            { perk("Each sword Break adds 2s to SAM", 7, 4), perk("Up to 20s of SAM per activation", 6, 1), (perk("Longer emerald trails", 6, 2)) },
            { perk("+40% basic attack damage", 6, 1), (perk("+40% Sweep damage", 6, 2)) },
            { perk("SAM takes 35% less hit damage", 7, 0), perk("Heal 10% HP per Break in SAM", 7, 4), (perk("Extra energy wings", 6, 1)) },
            { perk("Eight explosions per dive", 7, 4), (perk("Ground fire hits six times", 7, 0)) },
            { perk("Double SAM Super Break damage", 7, 4), perk("Two phantom dives at 60% each", 7, 0), (perk("White-hot armor and butterfly burst", 6, 2)) }
        }
    };
    table.insert(v3, table_freeze(v7));
end;

u1.FAMILIES = table.freeze(v3);

function u1.LevelLabel(p8: table, p9: number) -- Line: 289
    if p8.key == "firefly" then
        return "E" .. tostring(p9 - 1);
    end;

    return "Lv." .. tostring(p9);
end;

local u10 = {};
local u11 = {};
local u12 = {};

for _, v in ipairs(u1.FAMILIES) do
    u10[v.material] = true;
    local v13 = v;

    for i, v2 in ipairs(v.ids) do
        u11[v2] = v13;
        u12[v2] = i;
    end;
end;

function u1.Find(p14) -- Line: 305
    -- upvalues: u11 (copy), u12 (copy)
    if typeof(p14) == "number" then
        return u11[p14], u12[p14];
    end;

    return nil, nil;
end;

function u1.IsUpgradeable(p15) -- Line: 310
    -- upvalues: u11 (copy)
    local v16;

    if typeof(p15) == "number" then
        v16 = u11[p15] ~= nil;
    else
        v16 = false;
    end;

    return v16;
end;

function u1.Max(p17: table) -- Line: 314
    return #p17.ids;
end;

function u1.NextStep(p18: table, p19: number) -- Line: 319
    return p18.levels[p19 + 1];
end;

function u1.UpgradeTarget(p20: table, p21: number) -- Line: 324
    -- upvalues: u1 (copy)
    local math_min_ret = math.min(p21 + 1, u1.Max(p20));

    while math_min_ret < u1.Max(p20) do
        local v22 = p20.levels[math_min_ret + 1];

        if v22.copies > 0 or v22.cost > 0 then
            break;
        end;

        math_min_ret = math_min_ret + 1;
    end;

    return math_min_ret;
end;

function u1.AbilityChance(p23: table, p24: number) -- Line: 335
    local ability = p23.ability;

    return ability and (ability.chance[p24] or 0) or 0;
end;

function u1.UnlockText(p25: table, p26: number) -- Line: 341
    local v27 = {};

    for _, v in ipairs(p25.unlocks[p26] or {}) do
        table.insert(v27, v.name);
    end;

    return table.concat(v27, ", ");
end;

local function count(p28: userdata, p29: number) -- Line: 347
    local Attribute = p28:GetAttribute("Inventory_" .. p29);

    if typeof(Attribute) ~= "number" then
        return 0;
    end;

    local math_floor_ret = math.floor(Attribute);

    return math.max(0, math_floor_ret);
end;

function u1.Spares(p30: userdata, p31: number) -- Line: 354
    -- upvalues: u1 (copy), script_Parent (copy)
    local v32 = u1.Find(p31);

    if not v32 then
        return 0;
    end;

    local Attribute = p30:GetAttribute("Inventory_" .. v32.material);
    local v33;

    if typeof(Attribute) == "number" then
        local math_floor_ret = math.floor(Attribute);
        v33 = math.max(0, math_floor_ret);
    else
        v33 = 0;
    end;

    if v32.key == "firefly" then
        local InventoryConfig = require(script_Parent.InventoryConfig);

        if InventoryConfig.IsAllAltBound(p30, p31) then
            return 0;
        end;

        v33 = v33 - InventoryConfig.AltBound(p30, v32.material);
    end;

    if p31 == v32.material then
        v33 = v33 - 1;
    end;

    return math.max(0, v33);
end;

function u1.Owned(p34: userdata) -- Line: 371
    -- upvalues: u1 (copy)
    local v35 = {};

    for _, v in ipairs(u1.FAMILIES) do
        local v36 = v;

        for i, v2 in ipairs(v.ids) do
            local Attribute = p34:GetAttribute("Inventory_" .. v2);
            local v37;

            if typeof(Attribute) == "number" then
                local math_floor_ret = math.floor(Attribute);
                v37 = math.max(0, math_floor_ret);
            else
                v37 = 0;
            end;

            if v37 > 0 then
                table.insert(v35, {
                    id = v2,
                    family = v36,
                    level = i,
                    count = v37
                });
            end;
        end;
    end;

    return v35;
end;

function u1.Ready(p38: userdata, p39: number) -- Line: 383
    -- upvalues: u1 (copy)
    local v40, v41 = u1.Find(p39);

    if v40 and v41 then
        local Attribute = p38:GetAttribute("Inventory_" .. p39);
        local v42;

        if typeof(Attribute) == "number" then
            local math_floor_ret = math.floor(Attribute);
            v42 = math.max(0, math_floor_ret);
        else
            v42 = 0;
        end;

        if v42 >= 1 then
            local v43 = u1.NextStep(v40, v41);
            local v44;

            if v43 == nil then
                v44 = false;
            else
                v44 = u1.Spares(p38, p39) >= v43.copies;
            end;

            return v44;
        end;
    end;

    return false;
end;

function u1.AnyReady(p45: userdata) -- Line: 391
    -- upvalues: u1 (copy)
    for _, v in ipairs(u1.Owned(p45)) do
        if u1.Ready(p45, v.id) then
            return true;
        end;
    end;

    return false;
end;

function u1.Watches(p46: string) -- Line: 399
    -- upvalues: u11 (copy), u10 (copy)
    local v47 = string.match(p46, "^Inventory_(%d+)$") or (string.match(p46, "^AltBound_(%d+)$") or string.match(p46, "^Bound_(%d+)$"));
    local v48 = tonumber(v47);
    local v49;

    if v48 == nil then
        v49 = false;
    else
        v49 = u11[v48] ~= nil and true or u10[v48] == true;
    end;

    return v49;
end;

return table.freeze(u1);