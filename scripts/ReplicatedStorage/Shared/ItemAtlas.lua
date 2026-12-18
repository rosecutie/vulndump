-- Decompiled with Potassium's decompiler.

local v1 = {
    require(script.Parent.ItemAtlasData1),
    require(script.Parent.ItemAtlasData2),
    require(script.Parent.ItemAtlasData3),
    require(script.Parent.ItemAtlasData4)
};

local function parseHexColor(p2: string?) -- Line: 47
    local v3;

    if p2 and #p2 == 6 then
        v3 = tonumber(p2, 16);
    else
        v3 = nil;
    end;

    if not v3 then
        return Color3.fromRGB(255, 255, 255);
    end;

    local Color3_fromRGB = Color3.fromRGB;
    local bit32_rshift_ret = bit32.rshift(v3, 16);
    local bit32_band_ret = bit32.band(bit32_rshift_ret, 255);
    local bit32_rshift_ret2 = bit32.rshift(v3, 8);

    return Color3_fromRGB(bit32_band_ret, bit32.band(bit32_rshift_ret2, 255), (bit32.band(v3, 255)));
end;

local ItemVisualEffects = require(script.Parent.ItemVisualEffects);

local function parseSeedInfo(p4: string) -- Line: 59
    -- upvalues: parseHexColor (copy)
    local string_split_ret = string.split(p4, ",");
    local v5 = tonumber(string_split_ret[7]);
    local v6 = {
        base = tonumber(string_split_ret[1]) or 0,
        overlay = tonumber(string_split_ret[2]) or 0,
        treeBase = tonumber(string_split_ret[3]) or 0,
        treeLeaves = tonumber(string_split_ret[4]) or 0,
        baseColor = parseHexColor(string_split_ret[5]),
        overlayColor = parseHexColor(string_split_ret[6])
    };

    if v5 and v5 > 0 then
        return v6, v5;
    end;

    return v6, nil;
end;

local v7 = {
    "tiles_page1.png",
    "player_faceitem.png",
    "player_shirt.png",
    "player_feet.png",
    "player_feet_icon.png",
    "player_hairhair.png",
    "player_hair.png",
    "player_pants.png",
    "player_handitem.png",
    "player_handitem_icon.png",
    "player_back.png",
    "player_face.png",
    "tiles_page2.png",
    "amorkolg.png",
    "player_hair2.png",
    "player_feet2.png",
    "player_feet2_icon.png",
    "player_chestitem.png",
    "player_chestitem_icon.png",
    "player_handitem2.png",
    "player_handitem2_icon.png",
    "tiles_page3.png",
    "player_faceitem2.png",
    "player_shirt2.png",
    "player_feet3.png",
    "player_feet3_icon.png",
    "vilpix.png",
    "player_back2.png",
    "player_hairhair2.png",
    "tiles_page4.png",
    "player_handitem3.png",
    "player_handitem3_icon.png",
    "player_faceitem3.png",
    "player_pants2.png",
    "player_pants2_icon.png",
    "firefly_tile.png",
    "tiles_page8.png",
    "fish_page1.png",
    "player_feet4.png",
    "player_feet4_icon.png",
    "tiles_page5.png",
    "tiles_page6.png",
    "player_handitem4.png",
    "player_handitem4_icon.png",
    "player_feet5.png",
    "player_feet5_icon.png",
    "tiles_page7.png",
    "player_faceitem4.png",
    "tiles_page10.png",
    "player_shirt3.png",
    "player_shirt3_icon.png",
    "player_faceitem5.png",
    "player_faceitem5_icon.png",
    "player_feet6.png",
    "player_feet6_icon.png",
    "d_aura.png",
    "player_artifact.png",
    "tiles_page9.png",
    "tiles_page14.png",
    "c_items1.png",
    "c_items1_icon.png",
    "firefly_longhand.png",
    "firefly_longhand_icon.png",
    "custom_long.png",
    "custom_long_icon.png",
    "player_chestitem2.png",
    "player_chestitem2_icon.png",
    "player_faceitem6.png",
    "player_faceitem6_icon.png",
    "player_hair3.png",
    "player_hair3_icon.png",
    "player_handitem5.png",
    "player_handitem5_icon.png",
    "player_feet7.png",
    "player_feet7_icon.png",
    "gd_page1.png",
    "tiles_page11.png",
    "gd_page2.png",
    "player_hair4.png",
    "player_hair4_icon.png",
    "player_faceitem7.png",
    "player_faceitem7_icon.png",
    "player_feet8.png",
    "player_feet8_icon.png",
    "player_shirt4.png",
    "player_shirt4_icon.png",
    "player_pants3.png",
    "player_pants3_icon.png",
    "stopia_page1.png",
    "player_handitem6.png",
    "player_handitem6_icon.png",
    "player_back3.png",
    "tiles_page12.png",
    "gui_rol_1.png",
    "gui_rol_2.png",
    "gui_rol_3.png",
    "gui_rol_4.png",
    "gui_rol_5.png",
    "gui_rol_6.png",
    "gd_page3.png",
    "player_hater.png",
    "player_hater_icon.png",
    "player_feet9.png",
    "player_feet9_icon.png",
    "player_hair5.png",
    "player_hair5_icon.png",
    "tiles_page13.png",
    "player_handitem7.png",
    "player_handitem7_icon.png",
    "player_shirt_monthly1.png",
    "player_shirt_monthly1_icon.png",
    "player_hair_monthly1.png",
    "player_hair_monthly1_icon.png",
    "player_longhanditem1.png",
    "player_longhanditem1_icon.png",
    "player_pants_monthly1.png",
    "player_pants_monthly1_icon.png",
    "player_feet_monthly1.png",
    "player_feet_monthly1_icon.png",
    "player_cosmetics2.png",
    "player_cosmetics2_icon.png",
    "player_cosmetics1.png",
    "player_cosmetics1_icon.png",
    "jeruk_icon.png",
    "player_feet10.png",
    "player_feet10_icon.png",
    "c_items5.png",
    "gui_board.png",
    "comhr.png",
    "comhr_icon.png",
    "player_feet11.png",
    "player_feet11_icon.png",
    "swords.png",
    "swords_icon.png",
    "player_feet12.png",
    "player_feet12_icon.png",
    "player_longhanditem2.png",
    "player_longhanditem2_icon.png",
    "player_feet13.png",
    "player_feet13_icon.png",
    "firefly.png",
    "firefly_icon.png",
    "tiles_gch.png",
    "es_egchmp.png",
    "es_egchmp_icon.png",
    "c_items4.png",
    "particles4.png",
    "tiles_page16.png",
    "st_caura_icon.png",
    "gtps/custom_shoes.png",
    "custom_items2.png",
    "player_feet14.png",
    "player_feet14_icon.png",
    "tiles_page15.png",
    "player_cosmetics3.png",
    "player_cosmetics3_icon.png",
    "bf_begchmp_icon.png",
    "io_rif_icon.png",
    "player_feet15.png",
    "player_feet15_icon.png",
    "player_longhanditem3.png",
    "player_longhanditem3_icon.png",
    "player_feet16.png",
    "player_feet16_icon.png",
    "io_rif_wing_icon.png",
    "gui_board2.png",
    "player_longhanditem4.png",
    "player_longhanditem4_icon.png",
    "sam.png",
    "sam_icon.png",
    "tiles_page17.png",
    "tiles_candyblock.png",
    "particles11.png",
    "player_cosmetics4.png",
    "player_cosmetics4_icon.png",
    "firefly_model.png",
    "firefly_model_icon.png",
    "march7th_model.png",
    "march7th_model_icon.png",
    "march7th_fall.png",
    "march7th_punch.png",
    "cyrene_model.png",
    "cyrene_model_icon.png",
    "firefly_crops.png",
    "firefly_mining.png",
    "castorice_model.png",
    "evanescia_model.png",
    "evernight_model.png",
    "pollux_dragon.png",
    "silverwolf_model.png",
    "theherta_model.png",
    "ruanmei_model.png",
    "phainon_sword.png",
    "gaster_blaster.png",
    "sans_undertale.png",
    "firefly_wings_icon.png",
    "sunpaw_icon.png",
    "pet_materials.png",
    "rimuru_body.png",
    "caine.png",
    "ultimate_lord.png",
    "standard_pets_icon.png",
    "eclipse_scythe.png",
    "tidewhisker_otter_icon.png",
    "trade_set.png",
    "trade_set_icon.png",
    "trade_wings_icon.png",
    "heartbow.png",
    "exsc_wings_icon.png",
    "frost_wings_icon.png",
    "maestro_icon.png",
    "ratatouille_set.png",
    "lavinia_lantern_longhand.png",
    "lavinia_lantern_longhand_icon.png",
    "blackhole_icons.png",
    "sam_wings_icon.png",
    "maestro_raccoon_icon.png",
    "harvest_bonfire_items.png",
    "harvest_bonfire_icons.png",
    "astral_whale_icon.png",
    "megalodon_icon.png",
    "heartbow_currency.png",
    "azure_phoenix_wings_icon.png",
    "solar_phoenix_wings_icon.png",
    "azure_phoenix_upgrade_icon.png",
    "solar_phoenix_upgrade_icon.png",
    "b1_monkey_32.png",
    "dreamedge_weather_machine.png",
    "amphoreus_weather_machine.png",
    "elysian_weather_machine.png",
    "exnihilo_weather_machine.png",
    "starlight_blocks.png",
    "dungeon_blocks.png",
    "pet_tomes_elem.png",
    "shadow_anime_hair.png",
    "delve_armor_items.png",
    "delve_armor_icons.png",
    "player_feet_delve.png",
    "player_feet_delve_icon.png",
    "zz_albedo_icon.png",
    "zz_ice_cake.png",
    "zzz_lunara.png",
    "zzz_vesper.png",
    "zzz_wings_phainon_icon.png",
    "zzz_x_glitchboard_icon.png",
    "asta_katana.png",
    "celestial_scarf.png",
    "godzilla_claw.png"
};
local v8 = {};

for _, v in ipairs(v1) do
    for i in string.gmatch(v, "[^\n]+") do
        local string_split_ret = string.split(i, "\t");
        local v9 = tonumber(string_split_ret[1]);

        if v9 then
            local v10 = string_split_ret[2];
            local v11 = v7[tonumber(string_split_ret[3]) or 1] or v7[1];
            local v12 = (tonumber(string_split_ret[4]) or 0) * 32;
            local v13 = (tonumber(string_split_ret[5]) or 0) * 32;
            local v14 = tonumber(string_split_ret[6]) or 0;
            local v15 = tonumber(string_split_ret[7]) or 999;
            local v16 = tonumber(string_split_ret[8]) or 0;
            local v17 = tonumber(string_split_ret[9]) or 0;
            local v18 = tonumber(string_split_ret[10]) or 0;
            local v19 = tonumber(string_split_ret[11]) or 0;
            local v20 = tonumber(string_split_ret[12]) or 0;
            local v21 = tonumber(string_split_ret[13]) or 0;

            if v14 == 107 then
                v14 = 20;
                v21 = 9;
            end;

            local v22 = string_split_ret[14] or "";
            local v23 = string_split_ret[15] or "";
            local v24 = {
                id = v9,
                name = v10,
                sheet = v11,
                x = v12,
                y = v13,
                kind = v14,
                rarity = v15,
                editableType = v16,
                itemCategory = v17,
                spreadType = v18,
                collisionType = v19,
                breakHits = v20,
                clothingType = v21,
                visualEffect = ItemVisualEffects[v9]
            };

            if v22 ~= "" then
                local string_split_ret2 = string.split(v22, ",");
                local v25 = tonumber(string_split_ret2[1]);

                if v25 and v7[v25] then
                    v24.iconSheet = v7[v25];
                end;

                if string_split_ret2[2] and string_split_ret2[2] ~= "" then
                    local string_split_ret3 = string.split(string_split_ret2[2], ":");
                    local v26 = tonumber(string_split_ret3[1]);
                    local v27 = tonumber(string_split_ret3[2]);

                    if v26 and v27 then
                        v24.iconOffset = Vector2.new(v26 * 32, v27 * 32);
                    end;
                end;

                if string_split_ret2[3] and #string_split_ret2[3] == 6 then
                    v24.sleeveColor = parseHexColor(string_split_ret2[3]);
                end;
            end;

            if v23 ~= "" then
                local v28, v29 = parseSeedInfo(v23);

                if v14 == 19 then
                    v24.seed = v28;
                    v24.growTime = v29;
                else
                    v24.baseColor = v28.baseColor;
                    v24.overlayColor = v28.overlayColor;
                    v8[v9 + 1] = {
                        kind = 19,
                        editableType = 0,
                        itemCategory = 0,
                        spreadType = 1,
                        collisionType = 0,
                        breakHits = 1,
                        clothingType = 0,
                        id = v9 + 1,
                        name = v10 .. " Seed",
                        sheet = v11,
                        x = v12,
                        y = v13,
                        rarity = v15,
                        seed = v28,
                        growTime = v29
                    };
                end;
            end;

            v8[v9] = v24;
        end;
    end;
end;

local SeedGrowTimes = require(script.Parent.SeedGrowTimes);

for i, v in pairs(v8) do
    if v.kind == 19 then
        v.growTime = SeedGrowTimes.Get(i);
    elseif not v.baseColor then
        local v30 = v8[i + 1];

        if v30 and v30.seed then
            v.baseColor = v30.seed.baseColor;
            v.overlayColor = v30.seed.overlayColor;
        end;
    end;
end;

local ItemOverrides = script.Parent:FindFirstChild("ItemOverrides");

if ItemOverrides then
    local v31 = require(ItemOverrides);

    for i, v in pairs(v31) do
        local v32 = v8[i];

        if v32 then
            if v.sheet then
                v32.sheet = v.sheet;
            end;

            if v.x then
                v32.x = v.x;
            end;

            if v.y then
                v32.y = v.y;
            end;

            if v.iconSheet ~= nil then
                local v33;

                if v.iconSheet == "" then
                    v33 = nil;
                else
                    v33 = v.iconSheet;
                end;

                v32.iconSheet = v33;
            end;

            if v.iconOffset then
                v32.iconOffset = v.iconOffset;
            end;

            if v.spreadType then
                v32.spreadType = v.spreadType;
            end;
        end;
    end;
end;

return table.freeze(v8);