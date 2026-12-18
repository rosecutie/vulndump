-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local TopianRig = require(script.Parent.TopianRig);
local v1 = {};
local CANVAS_PX = TopianRig.CANVAS_PX;
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret = Color3.fromRGB(90, 255, 120);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 80, 230);

local function newCopy(p2) -- Line: 45
    local BillboardGui = Instance.new("BillboardGui");
    BillboardGui.Name = "TopianGlitch";
    BillboardGui.Adornee = p2.gui.Adornee;
    BillboardGui.LightInfluence = 0;
    BillboardGui.MaxDistance = p2.gui.MaxDistance;
    BillboardGui.ZIndexBehavior = Enum.ZIndexBehavior.Global;
    BillboardGui.Enabled = false;
    local Frame = Instance.new("Frame");
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.ClipsDescendants = true;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.Parent = BillboardGui;
    local Frame2 = Instance.new("Frame");
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.Size = UDim2.fromScale(1, 1);
    Frame2.Parent = Frame;
    local v3 = {};

    for i in p2.labels do
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.Name = i;
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageLabel.Visible = false;
        ImageLabel.Parent = Frame2;
        v3[i] = ImageLabel;
    end;

    BillboardGui.Parent = p2.gui.Parent;

    return {
        gui = BillboardGui,
        clip = Frame,
        inner = Frame2,
        labels = v3
    };
end;

local function sync(p4: table, p5: any, p6, p7: number) -- Line: 80
    for i, v in p4.labels do
        local v8 = p5.labels[i];
        local v9;

        if v8 == nil then
            v9 = false;
        else
            v9 = v8.Visible and v8.Parent == p5.gui;
        end;

        v.Visible = v9;

        if v9 then
            v.Image = v8.Image;
            v.ImageRectOffset = v8.ImageRectOffset;
            v.ImageRectSize = v8.ImageRectSize;
            v.AnchorPoint = v8.AnchorPoint;
            v.Size = v8.Size;
            v.Position = v8.Position;
            v.Rotation = v8.Rotation;
            v.ZIndex = v8.ZIndex;
            local ImageColor3 = v8.ImageColor3;
            v.ImageColor3 = Color3.new(ImageColor3.R * p6.R, ImageColor3.G * p6.G, ImageColor3.B * p6.B);
            v.ImageTransparency = 1 - (1 - v8.ImageTransparency) * (1 - p7);
        end;
    end;
end;

local function setBand(p10: table, p11: number?, p12: number?) -- Line: 101
    -- upvalues: CANVAS_PX (copy)
    local v13 = not p11 and 0 or p11 / CANVAS_PX + 0.5;
    local v14 = not p12 and 1 or p12 / CANVAS_PX + 0.5;
    p10.clip.Position = UDim2.fromScale(0, v13);
    p10.clip.Size = UDim2.fromScale(1, v14 - v13);
    p10.inner.Position = UDim2.fromScale(0, -v13 / (v14 - v13));
    p10.inner.Size = UDim2.fromScale(1, 1 / (v14 - v13));
end;

local function side(p15: userdata) -- Line: 110
    return p15:NextNumber() < 0.5 and -1 or 1;
end;

local function makeStep(p16: userdata) -- Line: 114
    -- upvalues: Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), Color3_new_ret (copy)
    local v17 = p16:NextNumber();

    if v17 < 0.4 then
        local v18 = p16:NextInteger(2, 4);

        return {
            hideMain = false,
            main = p16:NextNumber() < 0.5 and (p16:NextNumber() < 0.5 and -1 or 1) or 0,
            shots = {
                {
                    fade = 0.45,
                    behind = true,
                    shift = -v18,
                    tint = Color3_fromRGB_ret
                },
                {
                    fade = 0.45,
                    behind = true,
                    shift = v18,
                    tint = Color3_fromRGB_ret2
                }
            }
        };
    end;

    if v17 >= 0.7 then
        return v17 < 0.9 and {
            hideMain = false,
            main = (p16:NextNumber() < 0.5 and -1 or 1) * p16:NextInteger(2, 4),
            shots = {
                {
                    shift = 0,
                    fade = 0.5,
                    behind = true,
                    tint = Color3_fromRGB_ret
                }
            }
        } or {
            main = 0,
            hideMain = true,
            shots = {
                {
                    fade = 0.3,
                    behind = false,
                    shift = (p16:NextNumber() < 0.5 and -1 or 1) * p16:NextInteger(0, 1),
                    tint = Color3_fromRGB_ret
                }
            }
        };
    end;

    local v19 = p16:NextInteger(-16, -4);
    local v20 = { v19, v19 + p16:NextInteger(2, 5) };

    if p16:NextNumber() < 0.5 then
        local v21 = p16:NextInteger(v20[2] + 2, 8);
        table.insert(v20, v21);
        local v22 = v21 + p16:NextInteger(2, 5);
        table.insert(v20, v22);
    end;

    local v23 = nil;
    local v24 = {};

    for i = 1, #v20 + 1 do
        local v25 = v20[i];
        local v26 = {
            fade = 0,
            behind = false,
            shift = i % 2 ~= 0 and 0 or (p16:NextNumber() < 0.5 and -1 or 1) * p16:NextInteger(2, 5),
            top = v23,
            bottom = v25,
            tint = Color3_new_ret
        };
        table.insert(v24, v26);
        v23 = v25;
        local _ = i;
    end;

    return {
        main = 0,
        hideMain = true,
        shots = v24
    };
end;

function v1.new(p27: any, p28: number) -- Line: 162
    local Random_new_ret = Random.new();

    return {
        left = 0,
        step = nil,
        stepEnds = 0,
        synced = nil,
        rig = p27,
        random = Random_new_ret,
        copies = {},
        nextBurst = p28 + Random_new_ret:NextNumber(0.4, 1.2)
    };
end;

local function startStep(p29: table, p30: number) -- Line: 176
    -- upvalues: makeStep (copy)
    local random = p29.random;
    p29.left = p29.left - 1;
    p29.step = makeStep(random);
    p29.stepEnds = p30 + random:NextNumber(0.045, 0.085);
    p29.synced = nil;
end;

function v1.Update(p31: table, p32: number, p33: vector, p34: string) -- Line: 186
    -- upvalues: makeStep (copy), GuiService (copy), TopianRig (copy), newCopy (copy), sync (copy), setBand (copy)
    local rig = p31.rig;
    local Enabled = rig.gui.Enabled;
    local step = p31.step;

    if step and p31.stepEnds <= p32 then
        step = nil;
        p31.step = nil;

        if p31.left > 0 then
            local random = p31.random;
            p31.left = p31.left - 1;
            p31.step = makeStep(random);
            p31.stepEnds = p32 + random:NextNumber(0.045, 0.085);
            p31.synced = nil;
            step = p31.step;
        else
            p31.nextBurst = p32 + p31.random:NextNumber(1.2, 3.4);
        end;
    end;

    if GuiService.ReducedMotionEnabled then
        p31.step = nil;
        step = nil;
    elseif not step and p31.nextBurst <= p32 then
        p31.left = p31.random:NextInteger(3, 5);
        local random = p31.random;
        p31.left = p31.left - 1;
        p31.step = makeStep(random);
        p31.stepEnds = p32 + random:NextNumber(0.045, 0.085);
        p31.synced = nil;
        step = p31.step;
    end;

    local v35;

    if step then
        local v36 = TopianRig.PIXEL_SIZE * rig.scale;

        if step.main ~= 0 then
            rig.gui.StudsOffsetWorldSpace = p33 + Vector3.new(step.main * v36, 0, 0);
        end;

        if step.hideMain then
            rig.gui.Enabled = false;
        end;

        local v37 = p31.synced ~= p34;
        p31.synced = p34;

        for i, v in step.shots do
            local v38 = p31.copies[i];

            if not v38 then
                v38 = newCopy(rig);
                p31.copies[i] = v38;
                v37 = true;
            end;

            if v37 then
                sync(v38, rig, v.tint, v.fade);
                setBand(v38, v.top, v.bottom);
            end;

            v38.gui.Size = rig.gui.Size;
            local v39;

            if v.behind then
                v39 = p33.Z - 0.03;
            else
                v39 = p33.Z;
            end;

            v38.gui.StudsOffsetWorldSpace = Vector3.new(p33.X + v.shift * v36, p33.Y, v39);
            v38.gui.Enabled = Enabled;
        end;

        v35 = #step.shots;
    else
        v35 = 0;
    end;

    for i = v35 + 1, #p31.copies do
        p31.copies[i].gui.Enabled = false;
        local _ = i;
    end;
end;

function v1.Destroy(p40: table) -- Line: 239
    for _, v in p40.copies do
        v.gui:Destroy();
    end;

    table.clear(p40.copies);
    p40.step = nil;
end;

return v1;