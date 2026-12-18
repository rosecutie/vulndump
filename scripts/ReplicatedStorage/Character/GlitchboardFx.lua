-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local Shared = script.Parent.Parent.Shared;
local Glitchboard = require(Shared.Glitchboard);
local AssetImages = require(Shared.AssetImages);
local TopianRig = require(script.Parent.TopianRig);
local u1 = AssetImages.Get(Glitchboard.FX);
local u6 = {
    new = function(p2: number, p3: number, p4: vector) -- Line: 18, Name: new
        -- upvalues: Glitchboard (copy)
        return {
            last = (-1 / 0),
            launchAt = (-1 / 0),
            impactAt = (-1 / 0),
            motion = Glitchboard.new(p2, p3),
            pool = {},
            start = p4,
            launch = p4,
            launchDir = p3,
            impact = p4,
            impactDir = p3
        };
    end,

    Clear = function(p5: table) -- Line: 26, Name: Clear
        for _, v in p5.pool do
            v:Destroy();
        end;

        table.clear(p5.pool);
    end
};

function u6.Draw(u7: table, u8: any, p9: number, p10: vector, p11: number, p12: userdata?) -- Line: 31
    -- upvalues: GuiService (copy), u6 (copy), TopianRig (copy), u1 (copy)
    local v13;

    if p12 then
        v13 = p12:GetAttribute("PacketSweepAt");
    else
        v13 = p12;
    end;

    local v14;

    if p12 then
        v14 = p12:GetAttribute("PacketPickupAt");
    else
        v14 = p12;
    end;

    local v15 = typeof(v13) ~= "number" and (1 / 0) or p9 - v13;
    local v16 = typeof(v14) ~= "number" and (1 / 0) or p9 - v14;
    local v17;

    if v15 >= 0 then
        v17 = v15 < 1.6;
    else
        v17 = false;
    end;

    local v18;

    if v16 >= 0 then
        v18 = v16 < 0.36;
    else
        v18 = false;
    end;

    local ReducedMotionEnabled = GuiService.ReducedMotionEnabled;

    if ReducedMotionEnabled and not (v17 or v18) then
        if #u7.pool > 0 then
            u6.Clear(u7);
        end;

        return;
    end;

    local motion = u7.motion;
    local facing = motion.facing;
    local v19 = TopianRig.PIXEL_SIZE * u8.scale;
    local u20 = v19 / u8.gui.Size.X.Scale;
    local v21 = u8.torsoY + 31;

    if motion.flipped == p9 then
        u7.launch = p10;
        u7.launchAt = p9;
        u7.launchDir = facing;
    elseif motion.landed == p9 or motion.turned == p9 then
        u7.impact = p10;
        u7.impactAt = p9;
        u7.impactDir = facing;
    elseif not (v18 or (p9 - u7.last >= 0.027777777777777776 or (u7.last - motion.equipped < 0.64 or (u7.last - u7.launchAt < 0.6 or u7.last - u7.impactAt < 0.4)))) then
        return;
    end;

    u7.last = p9;
    local u22 = 0;

    local function sprite(p23: number, p24: number, p25: number, p26: number, p27: number, p28: number, p29: number, p30: number, p31: number, p32: number, p33: boolean?) -- Line: 60
        -- upvalues: u22 (ref), u7 (copy), u1 (ref), u8 (copy), u20 (copy)
        if p31 <= 0 or (math.abs(p25) > 170 or math.abs(p26) > 170) then
            return;
        end;

        u22 = u22 + 1;
        local v34 = u7.pool[u22];

        if not v34 then
            v34 = Instance.new("ImageLabel");
            v34.Name = "GlitchboardFX";
            v34.AnchorPoint = Vector2.new(0.5, 0.5);
            v34.BackgroundTransparency = 1;
            v34.ResampleMode = Enum.ResamplerMode.Pixelated;
            v34.Image = u1;
            v34.Parent = u8.gui;
            u7.pool[u22] = v34;
        end;

        if p33 then
            v34.ImageRectOffset = Vector2.new(p24 == 0 and 198 or 248, 71);
            v34.ImageRectSize = Vector2.new(3, 3);
        else
            local math_floor_ret = math.floor(p24);
            local math_clamp_ret = math.clamp(math_floor_ret, 0, 7);
            v34.ImageRectOffset = Vector2.new((math_clamp_ret + (p29 < 0 and 1 or 0)) * 64, p23 * 64);
            v34.ImageRectSize = Vector2.new(p29 * 64, 64);
        end;

        v34.Position = UDim2.fromScale(0.5 + p25 * u20, 0.5 + p26 * u20);
        v34.Size = UDim2.fromScale(p27 * u20, p28 * u20);
        v34.Rotation = p30;
        v34.ZIndex = p32;
        v34.ImageTransparency = 1 - math.clamp(p31, 0, 1);
        v34.Visible = true;
    end;

    local v35 = p9 - motion.equipped;

    if not ReducedMotionEnabled and v35 < 0.64 then
        local v36 = (u7.start - p10) / v19;
        sprite(1, v35 / 0.08, v36.X, -v36.Y + 3, 67, 67, facing, 0, 1, 7);
    end;

    local v37 = motion.boost * math.clamp((v35 - 0.15) * 6, 0, 1);

    if not (ReducedMotionEnabled or (v37 <= 0.04 or motion.frame >= 16 and motion.frame < 24)) then
        local v38 = 16 + 49 * v37;
        local v39 = math.clamp(-p11 * 0.065, -34, 34) + motion.tilt * 0.4;
        local math_rad_ret = math.rad(v39);
        local v40 = v38 * 30 / 64;
        local math_rad_ret2 = math.rad(motion.tilt);
        local v41 = v21 + 4 - math.sin(math_rad_ret2) * 20;
        sprite(2, v35 * 20 % 8, -(20 + math.cos(math_rad_ret) * v40) * facing, v41 - math.sin(math_rad_ret) * v40, v38, 48, facing, v39 * facing, v37, 8);
    end;

    local v42 = p9 - u7.launchAt;

    if not ReducedMotionEnabled and v42 < 0.6 then
        local v43 = (u7.launch - p10) / v19;
        sprite(0, v42 / 0.075, v43.X, 20 - v43.Y, 76, 76, u7.launchDir, 0, 1, 9);
    end;

    local v44 = p9 - u7.impactAt;

    if not ReducedMotionEnabled and v44 < 0.4 then
        local v45 = (u7.impact - p10) / v19;
        sprite(3, v44 / 0.05, v45.X, 21 - v45.Y, 57, 47, u7.impactDir, 0, 1, 30);
    end;

    if v17 then
        if ReducedMotionEnabled then
            sprite(0, 3, 0, v21 + 5, 74, 36, 1, 0, 0.65, 9);
        else
            for i = 0, 1 do
                local v46 = (v15 - i * 0.64) / 0.96;
                local v47;

                if v46 >= 0 and v46 < 1 then
                    local v48 = 34 + 118 * (1 - (1 - v46) ^ 2);
                    sprite(1, 2 + v46 * 5, 0, v21 - 6, v48, v48 * 0.77, 1, 0, math.min(1, v46 * 8) * (1 - v46 * v46), 6);
                    v47 = i;
                else
                    v47 = i;
                end;
            end;
        end;
    end;

    if v18 then
        if ReducedMotionEnabled then
            sprite(1, 0, 0, v21 + 4, 7, 7, 1, 0, 1, 31, true);
        else
            if p12 then
                p12 = p12:GetAttribute("PacketPickupTarget");
            end;

            local v49;

            if typeof(p12) == "Vector3" then
                v49 = (p12 - p10) / v19;
            else
                v49 = nil;
            end;

            for i = 0, 2 do
                local v50 = (v16 - i * 0.04) / 0.28;
                local v51;

                if v50 >= 0 and v50 < 1 then
                    local v52 = i == 1 and -1 or 1;
                    local v53 = 9 - 5 * v50 * v50;
                    local v54;

                    if v49 then
                        v54 = v49.X;
                    else
                        v54 = v52 * (57 - i * 8);
                    end;

                    local v55;

                    if v49 then
                        v55 = -v49.Y;
                    else
                        v55 = v21 - 6 - i * 15;
                    end;

                    local math_sin_ret = math.sin(v50 * 3.141592653589793);
                    sprite(1, i % 2, v54 * (1 - v50 * v50) + v52 * (10 - i * 5) * math_sin_ret, v55 + (v21 + 3 - v55) * v50 * v50 - (i * 6 + 12) * math_sin_ret, v53, v53, 1, v52 * 90 * v50, math.min(1, v50 * 10), 31, true);
                    v51 = i;
                else
                    v51 = i;
                end;
            end;
        end;
    end;

    for i = u22 + 1, #u7.pool do
        u7.pool[i].Visible = false;
        local _ = i;
    end;
end;

return u6;