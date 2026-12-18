-- Decompiled with Potassium's decompiler.

local AssetImages = require(script.Parent.AssetImages);
local u1 = {
    CROWN_ID = 17270,
    CAPE_ID = 17272,
    CANVAS_PX = 416,
    CROWN_SHEET = "ashen_crown_pixel.png",
    CROWN_W = 40,
    CROWN_H = 40,
    CROWN_COLS = 8,
    CROWN_ANCHOR_Y = 0.825,
    CROWN_LIFT_PX = 13.5,
    CAPE_SHEET = "lantern_cape_pixel.png",
    CAPE_W = 80,
    CAPE_H = 56,
    CAPE_COLS = 6,
    CAPE_BODY_X = 42,
    CAPE_BODY_Y = 6,
    COLLAR_SHEET = "lantern_cape_collar.png",
    COLLAR_W = 32,
    COLLAR_H = 32,
    COLLAR_COLS = 4,
    CAPE_CLOSE_DELAY = 5,
    CAPE_WALK_SPEED = 0.65
};
local table_freeze_ret = table.freeze({
    closed = table.freeze({
        start = 0,
        count = 6,
        fps = 8,
        loop = true
    }),
    opening = table.freeze({
        start = 6,
        count = 4,
        fps = 14,
        loop = false
    }),
    walk = table.freeze({
        start = 10,
        count = 8,
        fps = 12,
        loop = true
    }),
    open_idle = table.freeze({
        start = 18,
        count = 8,
        fps = 9,
        loop = true
    }),
    jump = table.freeze({
        start = 26,
        count = 6,
        fps = 13,
        loop = true
    }),
    closing = table.freeze({
        start = 32,
        count = 4,
        fps = 11,
        loop = false
    })
});
u1.CAPE_PREVIEW_FRAMES = table.freeze({ 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 26, 27, 28, 29, 30, 31, 18, 19, 20, 21, 22, 23, 24, 25, 32, 33, 34, 35 });

function u1.NewCapeState() -- Line: 74
    return {
        phase = "closed",
        phaseAt = 0,
        lastMoveAt = -999
    };
end;

function u1.ResetCapeState(p2: table) -- Line: 82
    p2.phase = "closed";
    p2.phaseAt = 0;
    p2.lastMoveAt = -999;
end;

function u1.CrownFrame(p3: number, p4: boolean, p5: boolean?) -- Line: 88
    local v6 = p5 and 0.55 or 1;

    if p4 then
        return math.floor(p3 * 12 * v6) % 8 + 8;
    end;

    return math.floor(p3 * 10 * v6) % 8;
end;

function u1.StepCape(p7: table, p8: number, p9: number, p10: boolean, p11: boolean?) -- Line: 102
    -- upvalues: u1 (copy), table_freeze_ret (copy)
    local v12 = not p10 and u1.CAPE_WALK_SPEED < p9;

    if p10 then
        p7.lastMoveAt = p8;

        if p7.phase ~= "jump" then
            p7.phase = "jump";
            p7.phaseAt = p8;
        end;
    elseif v12 then
        p7.lastMoveAt = p8;

        if p7.phase == "closed" or p7.phase == "closing" then
            p7.phase = "opening";
            p7.phaseAt = p8;
        elseif p7.phase == "opening" then
            if table_freeze_ret.opening.count / table_freeze_ret.opening.fps <= p8 - p7.phaseAt then
                p7.phase = "walk";
                p7.phaseAt = p8;
            end;
        elseif p7.phase ~= "walk" then
            p7.phase = "walk";
            p7.phaseAt = p8;
        end;
    elseif p7.phase == "opening" then
        if table_freeze_ret.opening.count / table_freeze_ret.opening.fps <= p8 - p7.phaseAt then
            p7.phase = "open_idle";
            p7.phaseAt = p8;
        end;
    elseif p7.phase == "walk" or p7.phase == "jump" then
        p7.phase = "open_idle";
        p7.phaseAt = p8;
    elseif p7.phase == "open_idle" then
        if p8 - p7.lastMoveAt >= u1.CAPE_CLOSE_DELAY then
            p7.phase = "closing";
            p7.phaseAt = p8;
        end;
    elseif p7.phase == "closing" and table_freeze_ret.closing.count / table_freeze_ret.closing.fps <= p8 - p7.phaseAt then
        p7.phase = "closed";
        p7.phaseAt = p8;
    end;

    local v13 = table_freeze_ret[p7.phase];
    local math_max_ret = math.max(0, p8 - p7.phaseAt);
    local math_floor_ret = math.floor(math_max_ret * v13.fps * (p11 and 0.55 or 1));
    local v14;

    if v13.loop then
        v14 = math_floor_ret % v13.count;
    else
        v14 = math.min(v13.count - 1, math_floor_ret);
    end;

    local v15;

    if p7.phase == "jump" then
        v15 = 3;
    elseif p7.phase == "walk" or p7.phase == "open_idle" then
        v15 = 2;
    elseif p7.phase == "opening" then
        v15 = v14 >= 2 and 2 or 1;
    elseif p7.phase == "closing" then
        v15 = v14 < 2 and 2 or 0;
    else
        v15 = v14 % 6 >= 3 and 1 or 0;
    end;

    return v13.start + v14, v15, p7.phase;
end;

function u1.CrownRect(p16: number, p17: number) -- Line: 181
    -- upvalues: u1 (copy)
    local v18 = p16 % u1.CROWN_COLS;
    local v19 = p16 // u1.CROWN_COLS;
    local CROWN_W = u1.CROWN_W;
    local CROWN_H = u1.CROWN_H;

    if p17 < 0 then
        return Vector2.new((v18 + 1) * CROWN_W, v19 * CROWN_H), Vector2.new(-CROWN_W, CROWN_H);
    end;

    return Vector2.new(v18 * CROWN_W, v19 * CROWN_H), Vector2.new(CROWN_W, CROWN_H);
end;

function u1.CapeRect(p20: number, p21: number) -- Line: 191
    -- upvalues: u1 (copy)
    local v22 = p20 % u1.CAPE_COLS;
    local v23 = p20 // u1.CAPE_COLS;
    local CAPE_W = u1.CAPE_W;
    local CAPE_H = u1.CAPE_H;

    if p21 < 0 then
        return Vector2.new((v22 + 1) * CAPE_W, v23 * CAPE_H), Vector2.new(-CAPE_W, CAPE_H);
    end;

    return Vector2.new(v22 * CAPE_W, v23 * CAPE_H), Vector2.new(CAPE_W, CAPE_H);
end;

function u1.CollarRect(p24: number, p25: number) -- Line: 201
    -- upvalues: u1 (copy)
    local v26 = p24 % u1.COLLAR_COLS;
    local COLLAR_W = u1.COLLAR_W;
    local COLLAR_H = u1.COLLAR_H;

    if p25 < 0 then
        return Vector2.new((v26 + 1) * COLLAR_W, 0), Vector2.new(-COLLAR_W, COLLAR_H);
    end;

    return Vector2.new(v26 * COLLAR_W, 0), Vector2.new(COLLAR_W, COLLAR_H);
end;

function u1.CapePosition(p27: number, p28: number) -- Line: 210
    -- upvalues: u1 (copy)
    local v29;

    if p28 < 0 then
        v29 = 224 + u1.CAPE_BODY_X - u1.CAPE_W;
    else
        v29 = 192 - u1.CAPE_BODY_X;
    end;

    return UDim2.fromScale(v29 / u1.CANVAS_PX, (p27 + 208 - u1.CAPE_BODY_Y) / u1.CANVAS_PX);
end;

function u1.CollarPosition(p30: number) -- Line: 220
    -- upvalues: u1 (copy)
    return UDim2.fromScale(192 / u1.CANVAS_PX, (p30 + 208) / u1.CANVAS_PX);
end;

function u1.CreateCrownLabel(p31: userdata, p32: string?) -- Line: 224
    -- upvalues: u1 (copy), AssetImages (copy)
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = p32 or "AshenCrownPixel";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.AnchorPoint = Vector2.new(0.5, u1.CROWN_ANCHOR_Y);
    ImageLabel.Size = UDim2.fromScale(u1.CROWN_W / u1.CANVAS_PX, u1.CROWN_H / u1.CANVAS_PX);
    ImageLabel.Image = AssetImages.Get(u1.CROWN_SHEET);
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ZIndex = 46;
    ImageLabel.Parent = p31;

    return ImageLabel;
end;

function u1.CreateCapeLabels(p33: userdata, p34: string?, p35: string?) -- Line: 237
    -- upvalues: u1 (copy), AssetImages (copy)
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = p34 or "LanternCapePixel";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.AnchorPoint = Vector2.zero;
    ImageLabel.Size = UDim2.fromScale(u1.CAPE_W / u1.CANVAS_PX, u1.CAPE_H / u1.CANVAS_PX);
    ImageLabel.Image = AssetImages.Get(u1.CAPE_SHEET);
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ZIndex = 10;
    ImageLabel.Parent = p33;
    local ImageLabel2 = Instance.new("ImageLabel");
    ImageLabel2.Name = p35 or "LanternCapeCollar";
    ImageLabel2.BackgroundTransparency = 1;
    ImageLabel2.AnchorPoint = Vector2.zero;
    ImageLabel2.Size = UDim2.fromScale(u1.COLLAR_W / u1.CANVAS_PX, u1.COLLAR_H / u1.CANVAS_PX);
    ImageLabel2.Image = AssetImages.Get(u1.COLLAR_SHEET);
    ImageLabel2.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel2.ZIndex = 31;
    ImageLabel2.Parent = p33;

    return ImageLabel, ImageLabel2;
end;

function u1.ApplyStaticToRig(p36: any, p37: userdata, p38: number, p39: number, p40: boolean?) -- Line: 263
    -- upvalues: u1 (copy)
    local BonfireCrownPixel = p37:FindFirstChild("BonfireCrownPixel");

    if p38 == u1.CROWN_ID then
        if p36.labels and p36.labels.Hat then
            p36.labels.Hat.Visible = false;
        end;

        local v41 = BonfireCrownPixel or u1.CreateCrownLabel(p37, "BonfireCrownPixel");
        local v42 = p36.labels and p36.labels.Head;
        local v43;

        if v42 and v42.Visible then
            v43 = v42.Position.Y.Scale * u1.CANVAS_PX;
        else
            v43 = 208 + (p36.torsoY or -16);
        end;

        v41.Position = UDim2.fromScale(0.5, v43 / u1.CANVAS_PX);
        local v44, v45 = u1.CrownRect(2, 1);
        v41.ImageRectOffset = v44;
        v41.ImageRectSize = v45;
        v41.Visible = true;
    elseif BonfireCrownPixel then
        BonfireCrownPixel.Visible = false;
    end;

    local BonfireCapePixel = p37:FindFirstChild("BonfireCapePixel");
    local BonfireCapeCollar = p37:FindFirstChild("BonfireCapeCollar");

    if p39 ~= u1.CAPE_ID then
        if BonfireCapePixel then
            BonfireCapePixel.Visible = false;
        end;

        if BonfireCapeCollar then
            BonfireCapeCollar.Visible = false;
        end;

        return;
    end;

    if p36.labels and p36.labels.Back then
        p36.labels.Back.Visible = false;
    end;

    if p36.labels and p36.labels.BackRight then
        p36.labels.BackRight.Visible = false;
    end;

    if p36.labels and p36.labels.BackFront then
        p36.labels.BackFront.Visible = false;
    end;

    if not (BonfireCapePixel and BonfireCapeCollar) then
        if BonfireCapePixel then
            BonfireCapePixel:Destroy();
        end;

        if BonfireCapeCollar then
            BonfireCapeCollar:Destroy();
        end;

        BonfireCapePixel, BonfireCapeCollar = u1.CreateCapeLabels(p37, "BonfireCapePixel", "BonfireCapeCollar");
    end;

    local v46 = p36.torsoY or -16;
    local v47, v48 = u1.CapeRect(p40 and 18 or 0, 1);
    BonfireCapePixel.ImageRectOffset = v47;
    BonfireCapePixel.ImageRectSize = v48;
    BonfireCapePixel.Position = u1.CapePosition(v46, 1);
    BonfireCapePixel.Visible = true;
    local v49, v50 = u1.CollarRect(p40 and 2 or 0, 1);
    BonfireCapeCollar.ImageRectOffset = v49;
    BonfireCapeCollar.ImageRectSize = v50;
    BonfireCapeCollar.Position = u1.CollarPosition(v46);
    BonfireCapeCollar.Visible = true;
end;

return u1;