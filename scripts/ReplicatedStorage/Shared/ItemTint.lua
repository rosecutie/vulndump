-- Decompiled with Potassium's decompiler.

local ItemAtlas = require(script.Parent.ItemAtlas);
local u1 = {};
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret = Color3.fromRGB(195, 149, 130);
u1.WHITE = Color3_new_ret;
u1.DEFAULT_SKIN = Color3_fromRGB_ret;
u1.ANIM_ATTR = "ItemTintAnim";
u1.DIM_ATTR = "ItemTintDim";
u1.RAINBOW_DEG_PER_SEC = 20;
u1.VE_SKINTINT = 14;
u1.VE_COLORIZE = 20;
u1.VE_COLORIZE_TO_SHIRT = 21;
u1.VE_COLORIZE_ANIM = 22;
u1.VE_RAINBOW_SHIFT = 25;
u1.VE_COLORIZE_WITH_SKIN = 27;
u1.VE_DISCOLOR = 36;
u1.VE_PETCOLORED = 38;
u1.VE_SILKFOOT = 39;
local table_freeze_ret = table.freeze({
    [2454] = true,
    [2456] = true,
    [2458] = true,
    [2460] = true,
    [3318] = true,
    [3320] = true,
    [3322] = true,
    [3324] = true,
    [3326] = true,
    [3328] = true,
    [3330] = true,
    [3332] = true,
    [3334] = true,
    [3336] = true,
    [3338] = true,
    [3340] = true,
    [3342] = true,
    [3344] = true,
    [3346] = true,
    [3348] = true,
    [3350] = true,
    [3352] = true,
    [3892] = true,
    [3372] = true,
    [3374] = true,
    [3376] = true,
    [3378] = true,
    [3380] = true,
    [3698] = true,
    [3700] = true,
    [3702] = true
});
local table_freeze_ret2 = table.freeze({
    [6892] = true,
    [10824] = true
});

function u1.Combine(p2, p3) -- Line: 77
    -- upvalues: Color3_new_ret (copy)
    if not p2 then
        return p3 or Color3_new_ret;
    end;

    if not p3 then
        return p2;
    end;

    if p3.R >= 0.999 and (p3.G >= 0.999 and p3.B >= 0.999) then
        return p2;
    end;

    if p2.R >= 0.999 and (p2.G >= 0.999 and p2.B >= 0.999) then
        return p3;
    end;

    return Color3.new(math.clamp(p2.R + p3.R - 1, 0, 1), math.clamp(p2.G + p3.G - 1, 0, 1), (math.clamp(p2.B + p3.B - 1, 0, 1)));
end;

function u1.RainbowColor(p4: number, p5: number?, p6: number?, p7: number?) -- Line: 100
    -- upvalues: u1 (copy)
    local v8 = p4 * u1.RAINBOW_DEG_PER_SEC * (p5 or 1);

    if p6 ~= nil and p7 ~= nil then
        v8 = v8 + (p6 * 5 + p7 * 8);
    end;

    return Color3.fromHSV(v8 % 360 / 360, 1, 1);
end;

function u1.HasTwoColorSleeve(p9: number) -- Line: 109
    return p9 == 10 and true or bit32.bor(p9, 6) == 6;
end;

function u1.IsWhite(p10) -- Line: 113
    local v11;

    if p10 == nil then
        v11 = true;
    elseif p10.R >= 0.999 and p10.G >= 0.999 then
        v11 = p10.B >= 0.999;
    else
        v11 = false;
    end;

    return v11;
end;

function u1.Resolve(p12: any, p13: string, p14, p15: any) -- Line: 119
    -- upvalues: table_freeze_ret2 (copy), table_freeze_ret (copy), Color3_new_ret (copy), Color3_fromRGB_ret (copy)
    if not p12 then
        return nil;
    end;

    local visualEffect = p12.visualEffect;

    if not visualEffect or visualEffect == 0 then
        return nil;
    end;

    local v16 = p12.id or 0;

    if visualEffect == 20 then
        if table_freeze_ret2[v16] and (p13 == "icon" or p13 == "drop") then
            return nil;
        end;

        local v17 = not table_freeze_ret[v16];
        local v18 = {
            rainbow = false,
            base = p12.baseColor or Color3_new_ret
        };
        local v19;

        if v17 then
            v19 = p12.overlayColor or Color3_new_ret;
        else
            v19 = nil;
        end;

        v18.overlay = v19;
        v18.hasOverlay = v17;

        return v18;
    end;

    if visualEffect == 22 then
        return {
            hasOverlay = true,
            rainbow = false,
            base = p12.baseColor or Color3_new_ret,
            overlay = p12.overlayColor or Color3_new_ret
        };
    end;

    if visualEffect == 27 then
        if table_freeze_ret2[v16] and (p13 == "icon" or p13 == "drop") then
            return nil;
        end;

        local v20;

        if p13 == "worn" or p13 == "icon" then
            v20 = p14 or Color3_fromRGB_ret;
        else
            v20 = p12.overlayColor or Color3_new_ret;
        end;

        return {
            hasOverlay = true,
            rainbow = false,
            base = p12.baseColor or Color3_new_ret,
            overlay = v20
        };
    end;

    if visualEffect == 38 or visualEffect == 39 then
        return {
            hasOverlay = true,
            rainbow = false,
            base = p12.baseColor or Color3_new_ret,
            overlay = Color3_new_ret
        };
    end;

    if visualEffect == 36 then
        return {
            overlay = nil,
            hasOverlay = false,
            rainbow = false,
            base = p12.overlayColor or Color3_new_ret
        };
    end;

    if visualEffect == 21 then
        return p13 == "worn" and (p15 and p15.overlayColor) and {
            overlay = nil,
            hasOverlay = false,
            rainbow = false,
            base = p15.overlayColor
        } or nil;
    end;

    if visualEffect == 14 then
        return p13 == "worn" and {
            overlay = nil,
            hasOverlay = false,
            rainbow = false,
            base = p14 or Color3_fromRGB_ret
        } or (p13 == "icon" and p14 ~= nil and {
            overlay = nil,
            hasOverlay = false,
            rainbow = false,
            base = p14
        } or nil);
    end;

    return visualEffect == 25 and {
        base = nil,
        overlay = nil,
        hasOverlay = false,
        rainbow = true,
        rainbowRate = p12.kind == 20 and 2 or 1
    } or nil;
end;

function u1.ResolveById(p21: number?, p22: string, p23, p24: number?) -- Line: 227
    -- upvalues: ItemAtlas (copy), u1 (copy)
    if not p21 then
        return nil;
    end;

    local v25 = ItemAtlas[p21];

    if not v25 then
        return nil;
    end;

    local v26;

    if p24 then
        v26 = ItemAtlas[p24];
    else
        v26 = nil;
    end;

    return u1.Resolve(v25, p22, p23, v26);
end;

local success, result = pcall(function() -- Line: 247
    return game:GetService("RunService");
end);

if success then
    if result == nil then
        success = false;
    else
        success = result:IsClient();
    end;
end;

local u27 = setmetatable({}, {
    __mode = "k"
});
local u28 = nil;
local u29 = 0;

local function rateFromAttr(p30) -- Line: 257
    return p30 == "RainbowCloth" and 2 or (p30 == "Rainbow" and 1 or nil);
end;

local function ensureRainbowLoop() -- Line: 266
    -- upvalues: u28 (ref), success (copy), result (copy), u29 (ref), u27 (copy), u1 (copy)
    if u28 or not (success and result) then
        return;
    end;

    u28 = result.RenderStepped:Connect(function(p31: number) -- Line: 270
        -- upvalues: u29 (ref), u27 (ref), u1 (ref), u28 (ref)
        u29 = u29 + p31;

        if u29 < 0.03333333333333333 then
            return;
        end;

        u29 = 0;
        local os_clock_ret = os.clock();
        local v32 = false;

        for i, _ in pairs(u27) do
            local Attribute = i:GetAttribute(u1.ANIM_ATTR);
            local v33 = Attribute == "RainbowCloth" and 2 or (Attribute == "Rainbow" and 1 or nil);

            if v33 then
                v32 = true;

                if i:IsDescendantOf(game) and i.Visible then
                    local v34 = u1.RainbowColor(os_clock_ret, v33);
                    local Attribute2 = i:GetAttribute(u1.DIM_ATTR);

                    if typeof(Attribute2) == "Color3" then
                        v34 = Color3.new(v34.R * Attribute2.R, v34.G * Attribute2.G, v34.B * Attribute2.B);
                    end;

                    i.ImageColor3 = v34;
                end;
            else
                u27[i] = nil;
            end;
        end;

        if not v32 and u28 then
            u28:Disconnect();
            u28 = nil;
        end;
    end);
end;

function u1.TrackRainbow(u35: userdata, p36: number?) -- Line: 303
    -- upvalues: u1 (copy), success (copy), u27 (copy), u28 (ref), result (copy), u29 (ref)
    local v37 = p36 == 2 and 2 or 1;
    u35:SetAttribute(u1.ANIM_ATTR, v37 == 2 and "RainbowCloth" or "Rainbow");

    if success and typeof(u35) == "Instance" then
        local v38 = u1.RainbowColor(os.clock(), v37);
        local Attribute = u35:GetAttribute(u1.DIM_ATTR);

        if typeof(Attribute) == "Color3" then
            v38 = Color3.new(v38.R * Attribute.R, v38.G * Attribute.G, v38.B * Attribute.B);
        end;

        u35.ImageColor3 = v38;

        if not u27[u35] then
            u35.Destroying:Once(function() -- Line: 314
                -- upvalues: u27 (ref), u35 (copy)
                u27[u35] = nil;
            end);
        end;

        u27[u35] = v37;

        if not u28 and success then
            if not result then
                return;
            end;

            u28 = result.RenderStepped:Connect(function(p39: number) -- Line: 270
                -- upvalues: u29 (ref), u27 (ref), u1 (ref), u28 (ref)
                u29 = u29 + p39;

                if u29 < 0.03333333333333333 then
                    return;
                end;

                u29 = 0;
                local os_clock_ret = os.clock();
                local v40 = false;

                for i, _ in pairs(u27) do
                    local Attribute2 = i:GetAttribute(u1.ANIM_ATTR);
                    local v41 = Attribute2 == "RainbowCloth" and 2 or (Attribute2 == "Rainbow" and 1 or nil);

                    if v41 then
                        v40 = true;

                        if i:IsDescendantOf(game) and i.Visible then
                            local v42 = u1.RainbowColor(os_clock_ret, v41);
                            local Attribute3 = i:GetAttribute(u1.DIM_ATTR);

                            if typeof(Attribute3) == "Color3" then
                                v42 = Color3.new(v42.R * Attribute3.R, v42.G * Attribute3.G, v42.B * Attribute3.B);
                            end;

                            i.ImageColor3 = v42;
                        end;
                    else
                        u27[i] = nil;
                    end;
                end;

                if not v40 and u28 then
                    u28:Disconnect();
                    u28 = nil;
                end;
            end);
        end;
    end;
end;

function u1.RegisterSubtree(p43: userdata) -- Line: 324
    -- upvalues: success (copy), u1 (copy)
    if not success then
        return;
    end;

    if p43:IsA("ImageLabel") then
        local Attribute = p43:GetAttribute(u1.ANIM_ATTR);
        local v44 = Attribute == "RainbowCloth" and 2 or (Attribute == "Rainbow" and 1 or nil);

        if v44 then
            u1.TrackRainbow(p43, v44);
        end;
    end;

    for _, descendant in ipairs(p43:GetDescendants()) do
        if descendant:IsA("ImageLabel") then
            local Attribute = descendant:GetAttribute(u1.ANIM_ATTR);
            local v45 = Attribute == "RainbowCloth" and 2 or (Attribute == "Rainbow" and 1 or nil);

            if v45 then
                u1.TrackRainbow(descendant, v45);
            end;
        end;
    end;
end;

function u1.ClearAnim(p46: userdata, p47: boolean?) -- Line: 345
    -- upvalues: u1 (copy), u27 (copy)
    if p46:GetAttribute(u1.ANIM_ATTR) ~= nil then
        p46:SetAttribute(u1.ANIM_ATTR, nil);
    end;

    if p46:IsA("ImageLabel") then
        u27[p46] = nil;
    end;

    if p47 then
        for _, descendant in ipairs(p46:GetDescendants()) do
            if descendant:GetAttribute(u1.ANIM_ATTR) ~= nil then
                descendant:SetAttribute(u1.ANIM_ATTR, nil);
            end;

            if descendant:IsA("ImageLabel") then
                u27[descendant] = nil;
            end;
        end;
    end;
end;

return u1;