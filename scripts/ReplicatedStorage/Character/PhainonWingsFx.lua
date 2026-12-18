-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local Shared = script.Parent.Parent.Shared;
local AssetImages = require(Shared.AssetImages);
local PhainonWings = require(Shared.PhainonWings);
local TopianRig = require(script.Parent.TopianRig);
local v1 = {};
local u2 = AssetImages.Get("zzz_wings_phainon_fx.png");

function v1.new(p3: number) -- Line: 26
    -- upvalues: PhainonWings (copy)
    return {
        origin = Vector3.new(0, 0, 0),
        direction = 1,
        last = (-1 / 0),
        cometSide = 1,
        motion = PhainonWings.new(p3),
        pool = {}
    };
end;

function v1.Clear(p4: table) -- Line: 31
    for _, v in p4.pool do
        v:Destroy();
    end;

    table.clear(p4.pool);
end;

function v1.Draw(u5: table, u6: any, p7: number, p8: vector, p9: number, p10: string, p11: userdata?) -- Line: 36
    -- upvalues: TopianRig (copy), PhainonWings (copy), u2 (copy), GuiService (copy)
    local motion = u5.motion;
    local v12 = p7 - motion.equipped;
    local v13 = p7 - motion.burst;
    local v14;

    if p11 then
        v14 = p11:GetAttribute("SunfallAt");
    else
        v14 = p11;
    end;

    local v15 = typeof(v14) ~= "number" and (1 / 0) or p7 - v14;
    local v16;

    if v15 >= 0 then
        v16 = v15 < 0.9;
    else
        v16 = false;
    end;

    if motion.burst == p7 then
        u5.origin = p8;
        u5.direction = p9;
    elseif not v16 and p7 - u5.last < 0.027777777777777776 then
        return;
    end;

    u5.last = p7;
    local v17 = TopianRig.PIXEL_SIZE * u6.scale;
    local v18 = not workspace.CurrentCamera and 1 or PhainonWings.Fit(workspace.CurrentCamera.ViewportSize);
    local u19 = v17 * v18 / u6.gui.Size.X.Scale;
    local u20 = TopianRig.PIXEL_SIZE / u6.gui.Size.X.Scale;
    local u21 = 0;

    local function sprite(p22: number, p23: number, p24: number, p25: number, p26: number, p27: number, p28: number, p29: number, p30: number, p31: boolean?) -- Line: 54
        -- upvalues: u20 (copy), u19 (copy), u6 (copy), u21 (ref), u5 (copy), u2 (ref)
        local v32;

        if p31 then
            v32 = u20;
        else
            v32 = u19;
        end;

        local v33 = not p31 and 182 or 208 * u6.scale + p27 / 2;

        if p28 <= 0 or (v33 < math.abs(p25) or v33 < math.abs(p26)) then
            return;
        end;

        u21 = u21 + 1;
        local v34 = u5.pool[u21];

        if not v34 then
            v34 = Instance.new("ImageLabel");
            v34.Name = "PhainonFX";
            v34.AnchorPoint = Vector2.new(0.5, 0.5);
            v34.BackgroundTransparency = 1;
            v34.ResampleMode = Enum.ResamplerMode.Pixelated;
            v34.Image = u2;
            v34.Parent = u6.gui;
            u5.pool[u21] = v34;
        end;

        local v35 = p23 < 192 and 64 or 32;
        local math_floor_ret = math.floor(p24);
        local math_clamp_ret = math.clamp(math_floor_ret, 0, 7);
        v34.Size = UDim2.fromScale(p27 * v32, p27 * v32);
        v34.ImageRectOffset = Vector2.new(p22 + (math_clamp_ret + (p30 < 0 and 1 or 0)) * v35, p23);
        local v36;

        if p30 < 0 then
            v36 = -v35;
        else
            v36 = v35;
        end;

        v34.ImageRectSize = Vector2.new(v36, v35);
        v34.Position = UDim2.fromScale(0.5 + p25 * v32, 0.5 + p26 * v32);
        v34.ImageTransparency = 1 - math.clamp(p28, 0, 1);
        v34.ZIndex = p29;
        v34.Visible = true;
    end;

    local ReducedMotionEnabled = GuiService.ReducedMotionEnabled;
    local math_min_ret = math.min(v12, v13);
    local v37 = (u6.torsoY + 13) / v18;
    local v38;

    if ReducedMotionEnabled then
        v38 = 0;
    else
        local math_min_ret2 = math.min(math_min_ret / 0.21, (1.2 - math_min_ret) / 0.56);
        v38 = math.clamp(math_min_ret2, 0, 1);
    end;

    local v39 = v37 - 19 / v18 - 7 - v38 * 6;
    sprite(0, 0, ReducedMotionEnabled and 0 or v12 / 0.15 % 8, 0, v39, v38 * 13 + 54, 1, 8, 1);

    if not ReducedMotionEnabled then
        if v13 < 1.32 then
            local v40 = math.clamp((v18 - 0.6) / 0.4, 0, 1) * 30 + 78;

            for i = 0, 7 do
                local v41 = (v13 - 0.08 - i * 0.031) / 1.02;
                local v42;

                if v41 > 0 and v41 < 1 then
                    local v43 = (i + 0.5) * 6.283185307179586 / 8 + (v41 - 0.5) * 0.28;
                    local v44 = 1 - 0.32 * (1 - v41) ^ 4 + 0.08 * v41;
                    local math_min_ret2 = math.min(v41 * 7, (1 - v41) * 3.2);
                    sprite(0, 256, i, v40 * v44 * math.cos(v43), v37 - 7 + 61 * v44 * math.sin(v43), math_min_ret2 * 5 + 15, math_min_ret2, 15, 1);
                    v42 = i;
                else
                    v42 = i;
                end;
            end;
        end;

        for i = 0, 1 do
            local v45 = (v12 + i * 0.87) % 1.74;
            local v46;

            if v45 < 0.48 then
                local v47;

                if i == 0 then
                    v47 = -p9;
                else
                    v47 = p9;
                end;

                sprite(256, 224, v45 / 0.06, (30 + v45 * 42) * v47, v37 + (i ~= 0 and -20 or 8 - v38 * 16), 17, 0.94, 14, p9);
                v46 = i;
            else
                v46 = i;
            end;
        end;

        if p10 ~= "Sit" then
            local v48 = (p10 == "Walk" or p10 == "Fall") and 0.94 or 1.85;
            local v49 = v12 % v48;

            if v49 < 0.82 then
                local v50 = math.floor(v12 / v48) % 2 == 0;
                local v51;

                if v50 then
                    v51 = -p9;
                else
                    v51 = p9;
                end;

                sprite(v50 and 0 or 256, 192, v49 * 10 % 8, (44 + v49 * 21 + math.sin(v49 * 6.283185307179586) * 5) * v51, v37 + (v50 and 9 or -10) + 31 * v49, 14, math.sin(v49 / 0.82 * 3.141592653589793) * 0.83, 9, p9);
            end;
        end;

        local v52 = (v13 - 0.14) / 0.4;

        if v52 >= 0 and v52 < 1 then
            sprite(0, 128, v52 * 8, -(68 + v52 * 18) * p9, v37 - 21 + v52 * 37, 61, 1, 13, p9);
        end;
    end;

    if v13 < 1.12 then
        local v53 = (u5.origin - p8) / (v17 * v18);
        local X = v53.X;
        local v54 = -v53.Y;
        local direction = u5.direction;

        if v13 < 0.48 then
            sprite(0, 64, v13 / 0.06, X, v54 + 15 / v18, ReducedMotionEnabled and 43 or 78, 1, 9, direction);
        end;

        if not ReducedMotionEnabled then
            for i = 0, 2 do
                local v55 = (v13 - 0.08 - i * 0.12) / 0.48;
                local v56;

                if v55 >= 0 and v55 < 1 then
                    sprite(0, 224, v55 * 8, X + (46 - i * 42 - 58 * v55) * direction, v54 - 108 + i * 13 + v55 * 73, 47 - i * 5, 1, 7, direction);
                    v56 = i;
                else
                    v56 = i;
                end;
            end;

            for i = 0, 4 do
                local v57 = (v13 - 0.14 - i * 0.043) / 0.8;
                local v58;

                if v57 >= 0 and v57 < 1 then
                    local v59 = i * 10 + 12 + (i * 7 + 34) * v57 + math.sin(v57 * 6.283185307179586 + i) * 6;
                    local v60;

                    if i % 2 == 0 then
                        v60 = -direction;
                    else
                        v60 = direction;
                    end;

                    sprite(i % 2 * 256, 192, (8 * v57 + i * 3) % 8, X + v60 * v59, v54 - 4 - i * 6 + v57 * v57 * 57 - math.sin(v57 * 3.141592653589793) * 21, i + 19, math.min(v57 * 9, (1 - v57) * 3), i % 2 == 0 and 13 or 8, direction);
                    v58 = i;
                else
                    v58 = i;
                end;
            end;
        end;
    end;

    local v61;

    if p11 then
        v61 = p11:GetAttribute("SunfallCharge");
    else
        v61 = p11;
    end;

    if typeof(v61) == "number" and v61 >= 1 then
        local v62 = v61 >= 4;
        local v63 = (not v62 or ReducedMotionEnabled) and 0 or math.sin(v12 * 6.283185307179586);

        for i = 1, math.min(4, v61) do
            local v64 = i > 2;
            sprite(0, 256, i, ((v64 and 18 or 34) + v38 * 4) * (i % 2 == 1 and -1 or 1), v39 + ((v64 and -27 or -9) - v38 * 5), not v62 and 13 or v63 + 16, 1, 16, 1);
            local _ = i;
        end;

        if v62 then
            sprite(256, 224, 3, 0, v39, v63 * 3 + 19, 1, 16, 1);
        end;
    end;

    if v16 then
        if p11 then
            p11 = p11:GetAttribute("SunfallTarget");
        end;
    else
        p11 = v16;
    end;

    if typeof(p11) == "Vector3" then
        local v65 = (p11 - p8) / TopianRig.PIXEL_SIZE;
        local X = v65.X;
        local v66 = -v65.Y;

        if ReducedMotionEnabled then
            sprite(0, 64, 3, X, v66, 44, 0.86, 16, 1, true);
            sprite(256, 224, 3, X, v66, v15 < 0.2 and 14 or 28, 1, 17, 1, true);
        elseif v15 < 0.2 then
            if u5.cast ~= v14 then
                u5.cast = v14;
                u5.cometSide = X > 0 and -1 or 1;
            end;

            sprite(0, 256, 5, X, v66, 25 - v15 / 0.2 * 10, 0.9, 16, 1, true);

            for i = 0, 2 do
                local v67 = (v15 - i * 0.03) / (0.2 - i * 0.03);
                local v68;

                if v67 >= 0 then
                    local v69;

                    if i == 1 then
                        v69 = -u5.cometSide;
                    else
                        v69 = u5.cometSide;
                    end;

                    local v70 = i == 0 and 76 or 38;
                    local v71 = (1 - v67 * v67) * (136 - i * 26) + v70 * 0.2;
                    sprite(0, 224, 1 + v67 * 4, X + v69 * v71, v66 - v71, v70, v67 * 6, 17, v69, true);
                    v68 = i;
                else
                    v68 = i;
                end;
            end;
        else
            local v72 = (v15 - 0.2) / 0.7;
            local v73 = 1 - (1 - v72) ^ 3;
            sprite(0, 64, 1 + 6 * v72, X, v66, 39 + 61 * v73, 1, 16, 1, true);
            sprite(256, 224, 3 + 4 * v72, X, v66, 66 - 42 * v72, 1 - v72, 19, 1, true);

            for i = -1, 1, 2 do
                sprite(0, 128, 2 + 5 * v72, X + i * v73 * 18, v66, 52, 1 - v72, 17, -i, true);
                local v74 = i;

                for i2 = 1, 2 do
                    sprite(256, 224, 2 + 5 * v72, X + v74 * (i2 * 14 + 9) * v73, v66 - (i2 == 1 and 41 or 18) * v73 + 24 * v72 * v72, 16, 1 - v72, 18, 1, true);
                    local _ = i2;
                end;
            end;
        end;
    end;

    for i = u21 + 1, #u5.pool do
        u5.pool[i].Visible = false;
        local _ = i;
    end;
end;

return v1;