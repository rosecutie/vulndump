-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local script_Parent = script.Parent;
local AssetImages = require(script_Parent.AssetImages);
local TopianNames = require(script_Parent.TopianNames);
local BowLevels = require(script_Parent.BowLevels);
local InventoryChrome = require(script_Parent.InventoryChrome);
local FireflySwordLevels = require(script_Parent.FireflySwordLevels);
local DungeonConfig = require(script_Parent.DungeonConfig);
local DungeonGearConfig = require(script_Parent.DungeonGearConfig);
local DungeonSkillTreeConfig = require(script_Parent.DungeonSkillTreeConfig);
local DungeonTitle = require(script_Parent.DungeonTitle);
local ElementalReactions = require(script_Parent.ElementalReactions);
local FireflyRelease = require(script_Parent.FireflyRelease);
local GameAudio = require(script_Parent.GameAudio);
local GameConsole = require(script_Parent.GameConsole);
local HatLevels = require(script_Parent.HatLevels);
local ItemAtlas = require(script_Parent.ItemAtlas);
require(script_Parent.ItemIcon);
local ItemRenderer = require(script_Parent.ItemRenderer);
local PetUiKit = require(script_Parent.PetUiKit);
local TopianRig = require(ReplicatedStorage.Character.TopianRig);
local v1 = {};
local FONT = InventoryChrome.FONT;
local FONT_SEMI = InventoryChrome.FONT_SEMI;
local FONT_MEDIUM = InventoryChrome.FONT_MEDIUM;
local Color3_fromRGB_ret = Color3.fromRGB(246, 250, 254);
local Color3_fromRGB_ret2 = Color3.fromRGB(182, 212, 232);
local Color3_fromRGB_ret3 = Color3.fromRGB(16, 30, 52);
local Color3_fromRGB_ret4 = Color3.fromRGB(11, 21, 38);
local Color3_fromRGB_ret5 = Color3.fromRGB(7, 14, 26);
local Color3_fromRGB_ret6 = Color3.fromRGB(15, 28, 50);
local Color3_fromRGB_ret7 = Color3.fromRGB(34, 58, 92);
local Color3_fromRGB_ret8 = Color3.fromRGB(98, 152, 204);
local Color3_fromRGB_ret9 = Color3.fromRGB(14, 20, 34);
local Color3_fromRGB_ret10 = Color3.fromRGB(9, 31, 42);
local Color3_fromRGB_ret11 = Color3.fromRGB(178, 132, 255);
local Color3_fromRGB_ret12 = Color3.fromRGB(22, 12, 40);
local Color3_fromRGB_ret13 = Color3.fromRGB(255, 210, 112);
local Color3_fromRGB_ret14 = Color3.fromRGB(88, 212, 148);
local Color3_fromRGB_ret15 = Color3.fromRGB(255, 164, 154);
local u2 = {
    {
        slot = "ShirtId",
        xmlSlot = "Shirt",
        equip = TopianRig.EquipShirt
    },
    {
        slot = "PantsId",
        xmlSlot = "Pants",
        equip = TopianRig.EquipPants
    },
    {
        slot = "HatId",
        xmlSlot = "Hat",
        equip = TopianRig.EquipHat
    },
    {
        slot = "FeetId",
        xmlSlot = "Feet",
        equip = TopianRig.EquipFeet
    },
    {
        slot = "HairId",
        xmlSlot = "Hair",
        equip = TopianRig.EquipHair
    },
    {
        slot = "FaceItemId",
        xmlSlot = "Face",
        equip = TopianRig.EquipFaceItem
    }
};
local u3 = { "head", "pants", "feet" };
local u4 = { "chest", "hand" };
local Vector2_new_ret = Vector2.new(0, -1);

local function blank(p5: userdata, p6: string, p7: number?) -- Line: 103
    local Frame = Instance.new("Frame");
    Frame.Name = p6;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = p7 or 4;
    Frame.Parent = p5;

    return Frame;
end;

local function solid(p8: userdata, p9: string, p10, p11: number?, p12: number?) -- Line: 113
    local Frame = Instance.new("Frame");
    Frame.Name = p9;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = p11 or 4;
    Frame.Parent = p8;
    Frame.BackgroundTransparency = 0;
    Frame.BackgroundColor3 = p10;

    if p12 and p12 > 0 then
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim.new(0, p12);
        UICorner.Parent = Frame;
    end;

    return Frame;
end;

local function txt(p13: userdata, p14: string, p15: string, p16: number, p17, p18: number?, p19: string?) -- Line: 125
    -- upvalues: FONT_MEDIUM (copy), FONT_SEMI (copy), FONT (copy), InventoryChrome (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p14;
    TextLabel.BackgroundTransparency = 1;
    local v20;

    if p19 == "body" then
        v20 = FONT_MEDIUM;
    elseif p19 == "card" or p19 == "num" then
        v20 = FONT_SEMI;
    else
        v20 = FONT;
    end;

    TextLabel.FontFace = v20;
    TextLabel.Text = p15;
    TextLabel.TextSize = p16;
    TextLabel.TextColor3 = p17;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel.ZIndex = p18 or 5;
    TextLabel.Parent = p13;

    if p19 == "title" then
        InventoryChrome.Shadow(TextLabel);
    end;

    return TextLabel;
end;

local function btn(p21: userdata, p22: string, p23: string, p24, p25, p26: number, u27: function) -- Line: 144
    -- upvalues: GameConsole (copy), InventoryChrome (copy), GameAudio (copy)
    local u28, v29 = GameConsole.PixelButton(p21, p22, p24);
    u28.Selectable = true;
    u28.ZIndex = p26;
    v29.ZIndex = p26 + 1;
    v29.Text = p23;
    v29.FontFace = InventoryChrome.FONT;
    u28.Activated:Connect(function() -- Line: 151
        -- upvalues: u28 (copy), GameAudio (ref), u27 (copy)
        if not u28.Interactable then
            return;
        end;

        GameAudio.Play("Click");
        u27();
    end);

    return u28, v29;
end;

local u30 = {
    Air = "Fire / Water / Ice / Lightning (Swirl AoE spread)",
    Water = "Fire (Vaporize 1.65x) · Ice (Freeze) · Nature (Bloom)",
    Fire = "Ice (Melt 1.85x) · Water (Vaporize) · Lightning (Overload)",
    Quantum = "Any Aura (Quantum Collapse DEF-ignoring burst)",
    Earth = "Frozen (Shatter) · Any Aura (Crystallize Shield)",
    Ice = "Fire (Melt 1.85x) · Water (Freeze) · Lightning (Superconduct)",
    Lightning = "Water (Electro-Charged) · Nature (Quicken) · Ice (Superconduct)",
    Nature = "Water (Bloom) · Lightning (Quicken) · Fire (Burning)"
};

local function elementVisual(p31: string) -- Line: 170
    -- upvalues: ElementalReactions (copy), Color3_fromRGB_ret12 (copy), Color3_fromRGB_ret10 (copy)
    local v32 = ElementalReactions.INFO[p31];
    local v33;

    if v32 and typeof(v32.color) == "Color3" then
        v33 = v32.color;
    else
        v33 = Color3.fromRGB(88, 196, 139);
    end;

    local v34;

    if p31 == "Fire" or (p31 == "Lightning" or p31 == "Quantum") then
        v34 = Color3_fromRGB_ret12;
    else
        v34 = Color3_fromRGB_ret10;
    end;

    local v35 = {
        color = v33,
        ink = v34
    };
    local v36;

    if v32 and typeof(v32.name) == "string" then
        v36 = v32.name;
    else
        v36 = p31;
    end;

    v35.name = v36;
    local v37;

    if v32 and typeof(v32.short) == "string" then
        v37 = v32.short;
    else
        v37 = string.upper((string.sub(p31, 1, 3)));
    end;

    v35.short = v37;

    return v35;
end;

local function aaInkForFill(p38) -- Line: 183
    -- upvalues: Color3_fromRGB_ret12 (copy), Color3_fromRGB_ret (copy)
    if p38.R * 0.299 + p38.G * 0.587 + p38.B * 0.114 > 0.36 then
        return Color3_fromRGB_ret12;
    end;

    return Color3_fromRGB_ret;
end;

local function weaponElementOf(p39: string) -- Line: 188
    -- upvalues: DungeonConfig (copy)
    local v40 = DungeonConfig.WeaponByKey(p39);

    return DungeonConfig.WeaponElement(v40);
end;

local function weaponReactionHintOf(p41: string) -- Line: 193
    -- upvalues: DungeonConfig (copy), u30 (copy)
    local WeaponReactionHint = DungeonConfig.WeaponReactionHint;

    if typeof(WeaponReactionHint) == "function" then
        local success, result = pcall(WeaponReactionHint, p41);

        if success and (typeof(result) == "string" and result ~= "") then
            return result;
        end;
    end;

    return "Best Reactions: " .. (u30[p41] or "Pair with a Battle Pet to trigger Elemental Reactions.");
end;

local function elementalResonanceOf(p42: string, p43: string?) -- Line: 203
    -- upvalues: DungeonConfig (copy)
    if typeof(p43) ~= "string" or p43 == "" then
        return nil;
    end;

    local ElementalResonance = DungeonConfig.ElementalResonance;

    if typeof(ElementalResonance) == "function" then
        local success, result = pcall(ElementalResonance, p42, p43);

        if success and typeof(result) == "table" then
            return result;
        end;
    end;

    return nil;
end;

local function drawElemIcon(p44: userdata, p45: string, p46: number, p47: number) -- Line: 213
    -- upvalues: PetUiKit (copy)
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "ElemIcon_" .. p45;
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Size = UDim2.fromOffset(p46, p46);
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ZIndex = p47;
    ImageLabel.Parent = p44;
    PetUiKit.ApplyIcon(ImageLabel, string.lower(p45));

    return ImageLabel;
end;

local function drawElemPill(p48: userdata, p49: string, p50: string, p51: number, p52: number, p53: boolean?) -- Line: 225
    -- upvalues: elementVisual (copy), drawElemIcon (copy), FONT (copy)
    local v54 = elementVisual(p50);
    local color = v54.color;
    local Frame = Instance.new("Frame");
    Frame.Name = p49;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = p52 or 4;
    Frame.Parent = p48;
    Frame.BackgroundTransparency = 0;
    Frame.BackgroundColor3 = color;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, 4);
    UICorner.Parent = Frame;
    local v55 = p51 >= 20 and 16 or 14;
    local v56 = drawElemIcon(Frame, p50, v55, p52 + 1);
    v56.AnchorPoint = Vector2.new(0, 0.5);
    v56.Position = UDim2.new(0, 4, 0.5, 0);
    local v57;

    if p53 then
        v57 = v54.short;
    else
        v57 = v54.name;
    end;

    local ink = v54.ink;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "L";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT;
    TextLabel.Text = v57;
    TextLabel.TextSize = p53 and 9 or 11;
    TextLabel.TextColor3 = ink;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel.ZIndex = p52 + 1 or 5;
    TextLabel.Parent = Frame;
    TextLabel.Position = UDim2.fromOffset(v55 + 4 + 3, 0);
    TextLabel.Size = UDim2.new(1, -(v55 + 4 + 6), 1, 0);
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;

    return Frame;
end;

local function numAttr(p58: userdata, p59: string) -- Line: 240
    local Attribute = p58:GetAttribute(p59);

    return typeof(Attribute) ~= "number" and 0 or Attribute;
end;

local function colAttr(p60: userdata, p61: string) -- Line: 245
    local Attribute = p60:GetAttribute(p61);

    if typeof(Attribute) == "Color3" then
        return Attribute;
    end;

    return nil;
end;

local function statSummaryString(p62) -- Line: 250
    local v63 = {};

    if p62.hp > 0 then
        table.insert(v63, "+" .. p62.hp .. " HP");
    end;

    if p62.def > 0 then
        table.insert(v63, "+" .. p62.def .. " DEF");
    end;

    if p62.dmg > 0 then
        table.insert(v63, "+" .. p62.dmg .. " ATK");
    end;

    if p62.crit > 0 then
        table.insert(v63, "+" .. p62.crit .. "% CRIT");
    end;

    if p62.cdmg > 0 then
        table.insert(v63, "+" .. p62.cdmg .. "% CDMG");
    end;

    if p62.blockPct > 0 then
        table.insert(v63, "+" .. p62.blockPct .. "% BLK");
    end;

    if p62.breakPct > 0 then
        table.insert(v63, "+" .. p62.breakPct .. "% BRK");
    end;

    if p62.dashReduce > 0 then
        table.insert(v63, string.format("-%.2fs Dash", p62.dashReduce));
    end;

    return #v63 <= 0 and "Cosmetic" or table.concat(v63, " · ");
end;

local function drawLeaderLine(p64: userdata, p65: userdata, p66: string, p67, p68, p69: boolean, p70, p71: number, p72: number, p73: number, p74: number) -- Line: 264
    -- upvalues: Color3_fromRGB_ret4 (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "Line_" .. p66;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = p73 or 4;
    Frame.Parent = p64;
    Frame.Size = UDim2.fromScale(1, 1);
    local v75 = p67.X + (p69 and 1 or -1) * 10;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Stub";
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.ZIndex = p73 or 4;
    Frame2.Parent = Frame;
    Frame2.BackgroundTransparency = 0;
    Frame2.BackgroundColor3 = p70;
    Frame2.BackgroundTransparency = p72;
    Frame2.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame2.Position = UDim2.fromOffset((p67.X + v75) * 0.5, p67.Y);
    Frame2.Size = UDim2.fromOffset(math.abs(v75 - p67.X) + 1, p71);
    local v76 = p68.X - v75;
    local v77 = p68.Y - p67.Y;
    local math_sqrt_ret = math.sqrt(v76 * v76 + v77 * v77);

    if math_sqrt_ret > 1 then
        local Frame3 = Instance.new("Frame");
        Frame3.Name = "Beam";
        Frame3.BackgroundTransparency = 1;
        Frame3.BorderSizePixel = 0;
        Frame3.ZIndex = p73 or 4;
        Frame3.Parent = Frame;
        Frame3.BackgroundTransparency = 0;
        Frame3.BackgroundColor3 = p70;
        Frame3.BackgroundTransparency = p72;
        Frame3.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame3.Position = UDim2.fromOffset((v75 + p68.X) * 0.5, (p67.Y + p68.Y) * 0.5);
        Frame3.Size = UDim2.fromOffset(math.ceil(math_sqrt_ret) + 1, p71);
        local math_atan2_ret = math.atan2(v77, v76);
        Frame3.Rotation = math.deg(math_atan2_ret);
    end;

    local v78 = p71 >= 2 and 7 or 5;
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "AnchorDot_" .. p66;
    Frame3.BackgroundTransparency = 1;
    Frame3.BorderSizePixel = 0;
    Frame3.ZIndex = p74 or 4;
    Frame3.Parent = p65;
    Frame3.BackgroundTransparency = 0;
    Frame3.BackgroundColor3 = p70;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, 99);
    UICorner.Parent = Frame3;
    Frame3.BackgroundTransparency = p71 >= 2 and 0.05 or math.clamp(p72, 0.15, 0.72);
    Frame3.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame3.Position = UDim2.fromOffset(p68.X, p68.Y);
    Frame3.Size = UDim2.fromOffset(v78, v78);
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Color = Color3_fromRGB_ret4;
    UIStroke.Thickness = 1;
    UIStroke.Parent = Frame3;
end;

local function ensureRig(p79: table) -- Line: 316
    -- upvalues: TopianRig (copy), ItemRenderer (copy)
    if p79.rigState then
        return p79.rigState;
    end;

    local Part = Instance.new("Part");
    Part.Name = "DungeonPaperDollRoot";
    local v80 = TopianRig.new(Part);
    v80.shadowGui.Enabled = false;
    p79.rigState = {
        root = Part,
        rig = v80,
        xmlAvatar = ItemRenderer.NewAvatar()
    };

    return p79.rigState;
end;

function v1.ReleaseRig(p81: table) -- Line: 326
    local rigState = p81.rigState;

    if not rigState then
        return;
    end;

    if rigState.rig and rigState.rig.gui then
        rigState.rig:MountToCanvas(rigState.rig.gui);
    end;
end;

local function dressPaperDoll(p82: any, p83: userdata, p84: userdata, p85: table, p86: number) -- Line: 334
    -- upvalues: u2 (copy), TopianRig (copy), ItemAtlas (copy), ItemRenderer (copy), BowLevels (copy), AssetImages (copy), HatLevels (copy)
    local rig = p82.rig;
    local v87 = p84.Character or p84;
    local Attribute = v87:GetAttribute("SkinId");

    if typeof(Attribute) ~= "number" then
        local Attribute2 = p84:GetAttribute("SkinId");
        Attribute = typeof(Attribute2) ~= "number" and 0 or Attribute2;
    end;

    rig:SetSkinColor(Attribute);
    local Attribute2 = v87:GetAttribute("RoleSkin");

    if typeof(Attribute2) ~= "number" then
        Attribute2 = p84:GetAttribute("RoleSkin");
    end;

    if typeof(Attribute2) ~= "number" then
        Attribute2 = nil;
    end;

    rig:SetRoleSkin(Attribute2);
    local u88 = {};

    for _, v in ipairs(u2) do
        v.equip(rig, 0);
        local Attribute3 = v87:GetAttribute(v.slot);
        local v89 = typeof(Attribute3) ~= "number" and 0 or Attribute3;

        if v89 ~= 0 and pcall(v.equip, rig, v89) then
            u88[v.xmlSlot] = v89;
        end;
    end;

    pcall(TopianRig.EquipBack, rig, 0);
    pcall(TopianRig.EquipHand, rig, 0);
    pcall(TopianRig.EquipChest, rig, 0);
    local head = p85.head;

    if typeof(head) == "number" and head > 0 then
        local v90 = ItemAtlas[head];
        local v91 = not v90 and 0 or v90.clothingType;

        if v91 == 4 then
            if pcall(TopianRig.EquipFaceItem, rig, head) then
                u88.Face = head;
            end;
        elseif v91 == 7 then
            if pcall(TopianRig.EquipHair, rig, head) then
                u88.Hair = head;
            end;
        elseif pcall(TopianRig.EquipHat, rig, head) then
            u88.Hat = head;
        end;
    end;

    local chest = p85.chest;

    if typeof(chest) == "number" and (chest > 0 and pcall(TopianRig.EquipShirt, rig, chest)) then
        u88.Shirt = chest;
    end;

    local pants = p85.pants;

    if typeof(pants) == "number" and (pants > 0 and pcall(TopianRig.EquipPants, rig, pants)) then
        u88.Pants = pants;
    end;

    local feet = p85.feet;

    if typeof(feet) == "number" and (feet > 0 and pcall(TopianRig.EquipFeet, rig, feet)) then
        u88.Feet = feet;
    end;

    if p86 > 0 then
        local v92 = ItemAtlas[p86];

        if v92 and v92.clothingType == 0 then
            if pcall(TopianRig.EquipHat, rig, p86) then
                u88.Hat = p86;
            end;
        elseif pcall(TopianRig.EquipHand, rig, p86) then
            u88.Hand = p86;
        end;
    end;

    local v93 = false;

    for _, v in pairs(u88) do
        if ItemRenderer.Has(v) then
            v93 = true;
            break;
        end;
    end;

    local v94 = {
        state = "Idle",
        facing = 1,
        stride = 1,
        reach = 0,
        placing = false,
        fallProgress = 0,
        blinking = false,
        target = Vector2.zero,
        jitter = Vector2.zero
    };
    local Attribute3 = v87:GetAttribute("HairColor");

    if typeof(Attribute3) ~= "Color3" then
        Attribute3 = nil;
    end;

    v94.hairColor = Attribute3;
    local Attribute4 = v87:GetAttribute("EyeColor");

    if typeof(Attribute4) ~= "Color3" then
        Attribute4 = nil;
    end;

    v94.eyeColor = Attribute4;
    local Attribute5 = v87:GetAttribute("PlaymodTint");

    if typeof(Attribute5) ~= "Color3" then
        Attribute5 = nil;
    end;

    v94.playmodTint = Attribute5;
    rig:MountToCanvas(p83);

    if v93 and p82.xmlAvatar then
        pcall(rig.ApplyPose, rig, v94);
        local os_clock_ret = os.clock();

        local function buildXmlCtx() -- Line: 408
            -- upvalues: os_clock_ret (copy), u88 (copy), rig (copy)
            return {
                now = os_clock_ret,
                dt = 0,
                onGround = true,
                vx = 0,
                vy = 0,
                facing = 1,
                action = "IDLE",
                punching = false,
                building = false,
                sitting = false,
                sleeping = false,
                dancing = false,
                zombie = false,
                dead = false,
                invisible = false,
                underWater = false,
                surfing = false,
                holdingJump = false,
                flying = false,
                transformed = false,
                headOnly = false,
                isMannequin = true,
                slots = u88,
                targetPx = Vector2.zero,
                worldPos = Vector3.new(0, 0, 0),
                targetWorld = nil,
                handPx = rig.handPx,
                backHandPx = rig.backHandPx,
                frontPivotPx = rig.frontPivotPx,
                backPivotPx = rig.backPivotPx,
                armAngle = rig.armAngles.X,
                backArmAngle = rig.armAngles.Y,
                frontArmShown = rig.frontArmShown,
                backArmShown = rig.backArmShown,
                backArmZ = rig.backArmZ,
                torsoY = rig.torsoY,
                footY = 0,
                punchAt = 0,
                punchSeq = 0
            };
        end;

        local v95 = ItemRenderer.Update(p82.xmlAvatar, buildXmlCtx(), nil);

        if v95.active then
            local table_clone_ret = table.clone(v94);
            table_clone_ret.xmlOptions = v95.options;
            table_clone_ret.xmlTransforms = v95.transforms;
            pcall(rig.ApplyPose, rig, table_clone_ret);

            if v95.options.clothingOffsetFromShoes ~= 0 or (v95.transforms.arm1Angle ~= nil or v95.transforms.arm2Angle ~= nil) then
                v95 = ItemRenderer.Update(p82.xmlAvatar, buildXmlCtx(), nil);
            end;
        end;

        pcall(rig.ApplyXmlDraws, rig, v95);
    else
        pcall(rig.ApplyPose, rig, v94);
        pcall(rig.ApplyXmlDraws, rig, nil);
    end;

    rig:MountToCanvas(p83);
    local DemiurgeBowOverlay = p83:FindFirstChild("DemiurgeBowOverlay");

    if p86 > 0 and BowLevels.IsBow(p86) then
        if not DemiurgeBowOverlay then
            DemiurgeBowOverlay = Instance.new("ImageLabel");
            DemiurgeBowOverlay.Name = "DemiurgeBowOverlay";
            DemiurgeBowOverlay.BackgroundTransparency = 1;
            DemiurgeBowOverlay.AnchorPoint = Vector2.new(0.5, 0.5);
            DemiurgeBowOverlay.Image = AssetImages.Get("heartbow.png");
            DemiurgeBowOverlay.ImageRectOffset = Vector2.zero;
            DemiurgeBowOverlay.ImageRectSize = Vector2.new(72, 172);
            DemiurgeBowOverlay.ResampleMode = Enum.ResamplerMode.Default;
            DemiurgeBowOverlay.ZIndex = 55;
            DemiurgeBowOverlay.Parent = p83;
        end;

        DemiurgeBowOverlay.Size = UDim2.fromScale(20.160000000000004 / TopianRig.CANVAS_PX, 48.160000000000004 / TopianRig.CANVAS_PX);
        DemiurgeBowOverlay.Position = UDim2.fromScale(222 / TopianRig.CANVAS_PX, 208 / TopianRig.CANVAS_PX);
        DemiurgeBowOverlay.Visible = true;
    elseif DemiurgeBowOverlay then
        DemiurgeBowOverlay.Visible = false;
    end;

    local Hat = u88.Hat;
    local TrailBlazeHatOverlay = p83:FindFirstChild("TrailBlazeHatOverlay");

    if typeof(Hat) ~= "number" or not HatLevels.IsHat(Hat) then
        if TrailBlazeHatOverlay then
            TrailBlazeHatOverlay.Visible = false;
        end;

        return;
    end;

    if not TrailBlazeHatOverlay then
        TrailBlazeHatOverlay = Instance.new("ImageLabel");
        TrailBlazeHatOverlay.Name = "TrailBlazeHatOverlay";
        TrailBlazeHatOverlay.BackgroundTransparency = 1;
        TrailBlazeHatOverlay.AnchorPoint = Vector2.new(0.5, 0.5);
        TrailBlazeHatOverlay.Image = AssetImages.Get("maestro_hat.png");
        TrailBlazeHatOverlay.ImageRectOffset = Vector2.zero;
        TrailBlazeHatOverlay.ImageRectSize = Vector2.new(66, 58);
        TrailBlazeHatOverlay.ResampleMode = Enum.ResamplerMode.Default;
        TrailBlazeHatOverlay.ZIndex = 56;
        TrailBlazeHatOverlay.Parent = p83;
    end;

    TrailBlazeHatOverlay.Size = UDim2.fromScale(33 / TopianRig.CANVAS_PX, 29 / TopianRig.CANVAS_PX);
    TrailBlazeHatOverlay.Position = UDim2.fromScale(207 / TopianRig.CANVAS_PX, 185 / TopianRig.CANVAS_PX);
    TrailBlazeHatOverlay.Visible = true;
end;

function v1.Render(u96: table) -- Line: 491
    -- upvalues: FireflySwordLevels (copy), FireflyRelease (copy), DungeonGearConfig (copy), DungeonConfig (copy), TopianNames (copy), Color3_fromRGB_ret3 (copy), DungeonTitle (copy), Color3_fromRGB_ret (copy), FONT (copy), InventoryChrome (copy), Color3_fromRGB_ret2 (copy), FONT_MEDIUM (copy), FONT_SEMI (copy), Color3_fromRGB_ret8 (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret9 (copy), GameConsole (copy), GameAudio (copy), Color3_fromRGB_ret14 (copy), Color3_fromRGB_ret15 (copy), Color3_fromRGB_ret13 (copy), Color3_fromRGB_ret7 (copy), TopianRig (copy), Vector2_new_ret (copy), ensureRig (copy), dressPaperDoll (copy), drawLeaderLine (copy), u3 (copy), u4 (copy), DungeonSkillTreeConfig (copy), Color3_fromRGB_ret11 (copy), drawElemPill (copy), elementVisual (copy), drawElemIcon (copy), u30 (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret12 (copy), statSummaryString (copy)
    local body = u96.body;
    local player = u96.player;
    local data = u96.data;
    local remote = u96.remote;
    local compact = u96.compact;
    local state = u96.state;
    local v97 = compact and 8 or 14;
    local v98 = 4;
    local v99 = (not data or typeof(data.activeWeapon) ~= "string") and "blade" or data.activeWeapon;
    local v100 = v99 == "firefly_sword" and "blade" or v99;
    local Character = player.Character;
    local v101;

    if Character then
        v101 = Character:GetAttribute("HandId");
    else
        v101 = Character;
    end;

    local u102 = FireflySwordLevels.Eidolon(v101);
    local u103;

    if v99 == "firefly_sword" then
        u103 = true;
    elseif v99 == "blade" then
        u103 = false;
    else
        u103 = FireflyRelease.Enabled;

        if u103 then
            if Character == nil then
                u103 = false;
            else
                u103 = FireflySwordLevels.IsSword(v101) and Character:GetAttribute("FireflyForm") ~= nil;
            end;
        end;
    end;

    local u104 = (not data or typeof(data.weaponChoice) ~= "string") and "auto" or data.weaponChoice;
    local v105 = (not data or typeof(data.ownedWeapons) ~= "table") and {} or data.ownedWeapons;
    local u106 = data and (tonumber(data.wornTitle) or 0) or 0;
    local v107 = (not data or typeof(data.unlockedTitles) ~= "table") and {} or data.unlockedTitles;
    local u108 = (not data or typeof(data.gear) ~= "table") and {} or data.gear;
    local v109 = (not data or typeof(data.ownedGear) ~= "table") and {} or data.ownedGear;
    local v110 = DungeonGearConfig.ComputeTotalStats(u108);
    local u111;

    if data and typeof(data.weaponLockSlot) == "string" then
        u111 = data.weaponLockSlot;
    else
        u111 = nil;
    end;

    if data and typeof(data.weaponLockItemId) == "number" then
        local _ = data.weaponLockItemId;
    end;

    local v112;

    if data and typeof(data.weaponLockName) == "string" then
        v112 = data.weaponLockName;
    else
        v112 = nil;
    end;

    if data and typeof(data.weaponLockLevel) == "number" then
        local _ = data.weaponLockLevel;
    end;

    if not u111 then
        for _, v in ipairs(DungeonGearConfig.ARMOR_SLOTS) do
            local v113 = u108[v];

            if typeof(v113) == "number" and v113 > 0 then
                local v114, _, v115 = DungeonConfig.IntegratedWeaponOfItem(v113);

                if v114 and v115 then
                    v112 = v114.name;
                    u111 = v;
                    break;
                end;
            end;
        end;
    end;

    local u116 = u96.inspectedWeapon or v100;

    if not DungeonConfig.IsHandWeaponKey(u116) then
        u116 = not DungeonConfig.IsHandWeaponKey(v100) and "blade" or v100;
    end;

    local u117 = not DungeonGearConfig.SLOTS[state.slot] and "hand" or state.slot;
    state.slot = u117;

    local function weaponInfoOf(p118: string) -- Line: 544
        -- upvalues: DungeonConfig (ref), u103 (copy)
        local v119 = DungeonConfig.WeaponByKey(p118 == "blade" and u103 and "firefly_sword" or p118);

        if v119 then
            return {
                key = v119.key,
                name = v119.name,
                kind = v119.kind,
                iconId = v119.iconId,
                accent = v119.accent,
                role = v119.role,
                source = v119.source,
                maxLevel = v119.maxLevel,
                comboSummary = v119.comboSummary,
                specialName = v119.specialName,
                specialSummary = v119.specialSummary,
                passiveSummary = v119.passiveSummary,
                sp = v119
            };
        end;

        local BLADE_PROFILE = DungeonConfig.BLADE_PROFILE;

        return {
            maxLevel = 1,
            sp = nil,
            key = BLADE_PROFILE.key,
            name = BLADE_PROFILE.name,
            kind = BLADE_PROFILE.kind,
            iconId = BLADE_PROFILE.iconId,
            accent = BLADE_PROFILE.accent,
            role = BLADE_PROFILE.role,
            source = BLADE_PROFILE.source,
            comboSummary = BLADE_PROFILE.comboSummary,
            specialName = BLADE_PROFILE.specialName,
            specialSummary = BLADE_PROFILE.specialSummary,
            passiveSummary = BLADE_PROFILE.passiveSummary
        };
    end;

    local u120 = weaponInfoOf(v100);
    local v121 = TopianNames.Get(player);
    local v122 = not data and "Glimmer III" or tostring(data.rankName or "Glimmer III");
    local v123 = not data and "Glimmer" or tostring(data.rankTier or "Glimmer");
    local v124 = not data and "spark" or tostring(data.rankEmblem or "spark");
    local v125 = data and (tonumber(data.rp) or 0) or 0;
    local v126 = u96.tierColor(v123);
    local v127 = (not data or typeof(data.bestTimes) ~= "table") and {} or data.bestTimes;
    local v128 = (1 / 0);
    local v129 = "No clears yet";

    for _, v in pairs(v127) do
        if typeof(v) == "number" and (v > 0 and v < v128) then
            v128 = v;
        end;
    end;

    if v128 < (1 / 0) then
        v129 = "Best Clear " .. u96.clockText(v128);
    end;

    local v130 = compact and 72 or 68;
    local Frame = Instance.new("Frame");
    Frame.Name = "IdentityCard";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = 5;
    Frame.Parent = body;
    Frame.BackgroundTransparency = 0;
    Frame.BackgroundColor3 = Color3_fromRGB_ret3;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, 8);
    UICorner.Parent = Frame;
    Frame.Position = UDim2.fromOffset(v97, v98);
    Frame.Size = UDim2.new(1, -v97 * 2, 0, v130);
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Color = v126;
    UIStroke.Thickness = 1.5;
    UIStroke.Transparency = 0.25;
    UIStroke.Parent = Frame;
    local v131 = u96.drawEmblem(Frame, v124, v126, compact and 30 or 36, 6);
    v131.AnchorPoint = Vector2.new(0, 0.5);
    v131.Position = UDim2.new(0, 10, 0.5, 0);
    local v132 = compact and 48 or 54;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "PlateHolder";
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.ZIndex = 8;
    Frame2.Parent = Frame;
    Frame2.Position = UDim2.fromOffset(v132, 8);
    Frame2.Size = UDim2.new(0.53, -v132, 0, 26);

    if u106 >= 1 and u106 <= 3 then
        DungeonTitle.AttachPreview(Frame2, u106, v121, compact and 15 or 17, 12);
    else
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "PlainName";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = FONT;
        TextLabel.Text = v121;
        TextLabel.TextSize = compact and 15 or 17;
        TextLabel.TextColor3 = Color3_fromRGB_ret;
        TextLabel.TextStrokeTransparency = 1;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel.ZIndex = 9;
        TextLabel.Parent = Frame2;
        InventoryChrome.Shadow(TextLabel);
        TextLabel.Size = UDim2.fromScale(1, 1);
        TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    end;

    local string_format_ret = string.format("%s · %s RP · %s", v122, u96.comma(v125), v129);
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Meta";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT_MEDIUM;
    TextLabel.Text = string_format_ret;
    TextLabel.TextSize = compact and 10 or 12;
    TextLabel.TextColor3 = Color3_fromRGB_ret2;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel.ZIndex = 7;
    TextLabel.Parent = Frame;
    TextLabel.Position = UDim2.fromOffset(v132, 38);
    TextLabel.Size = UDim2.new(0.54, -v132, 0, 20);
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "TitleQuick";
    Frame3.BackgroundTransparency = 1;
    Frame3.BorderSizePixel = 0;
    Frame3.ZIndex = 7;
    Frame3.Parent = Frame;
    Frame3.AnchorPoint = Vector2.new(1, 0.5);
    Frame3.Position = UDim2.new(1, -10, 0.5, 0);
    Frame3.Size = UDim2.new(0.45, 0, 1, -6);
    local v133 = {};

    for _, v in ipairs(v107) do
        if typeof(v) == "string" then
            v133[v] = true;
        end;
    end;

    local v134 = {};

    for _, v in ipairs(DungeonConfig.RANK_TITLES) do
        if v133[v.key] == true then
            table.insert(v134, v);
        end;
    end;

    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.Name = "TH";
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.FontFace = FONT_SEMI;
    TextLabel2.Text = "NAMEPLATE TITLE";
    TextLabel2.TextSize = 9;
    TextLabel2.TextColor3 = Color3_fromRGB_ret2;
    TextLabel2.TextStrokeTransparency = 1;
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel2.ZIndex = 8;
    TextLabel2.Parent = Frame3;
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Right;
    TextLabel2.Size = UDim2.new(1, 0, 0, 12);

    if #v134 == 0 then
        local Color3_fromRGB_ret16 = Color3.fromRGB(148, 192, 210);
        local TextLabel3 = Instance.new("TextLabel");
        TextLabel3.Name = "Hint";
        TextLabel3.BackgroundTransparency = 1;
        TextLabel3.FontFace = FONT_MEDIUM;
        TextLabel3.Text = "Unlock in Rewards -> Ranks";
        TextLabel3.TextSize = 10;
        TextLabel3.TextColor3 = Color3_fromRGB_ret16;
        TextLabel3.TextStrokeTransparency = 1;
        TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel3.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel3.ZIndex = 8;
        TextLabel3.Parent = Frame3;
        TextLabel3.TextXAlignment = Enum.TextXAlignment.Right;
        TextLabel3.Position = UDim2.fromOffset(0, 18);
        TextLabel3.Size = UDim2.new(1, 0, 0, 24);
        TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
    else
        local Frame4 = Instance.new("Frame");
        Frame4.Name = "Pills";
        Frame4.BackgroundTransparency = 1;
        Frame4.BorderSizePixel = 0;
        Frame4.ZIndex = 8;
        Frame4.Parent = Frame3;
        Frame4.Position = UDim2.fromOffset(0, 14);
        Frame4.Size = UDim2.new(1, 0, 0, 44);
        local UIListLayout = Instance.new("UIListLayout");
        UIListLayout.FillDirection = Enum.FillDirection.Horizontal;
        UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right;
        UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center;
        UIListLayout.Padding = UDim.new(0, 4);
        UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
        UIListLayout.Parent = Frame4;

        local function addTitlePill(p135: number, p136: string, u137: number, p138) -- Line: 647
            -- upvalues: u106 (copy), Frame4 (copy), Color3_fromRGB_ret8 (ref), Color3_fromRGB_ret4 (ref), Color3_fromRGB_ret9 (ref), remote (copy), GameConsole (ref), InventoryChrome (ref), GameAudio (ref), compact (copy)
            local v139;

            if u106 == u137 then
                v139 = Color3_fromRGB_ret8;
            else
                v139 = Color3_fromRGB_ret4;
            end;

            local function u140() -- Line: 649
                -- upvalues: remote (ref), u137 (copy)
                remote:FireServer("equipTitle", u137);
            end;

            local u141, v142 = GameConsole.PixelButton(Frame4, "TP_" .. u137, v139);
            u141.Selectable = true;
            u141.ZIndex = 9;
            v142.ZIndex = 10;
            v142.Text = p136;
            v142.FontFace = InventoryChrome.FONT;
            u141.Activated:Connect(function() -- Line: 151
                -- upvalues: u141 (copy), GameAudio (ref), u140 (copy)
                if not u141.Interactable then
                    return;
                end;

                GameAudio.Play("Click");
                u140();
            end);
            u141.LayoutOrder = p135;
            u141.Size = UDim2.fromOffset(compact and 48 or 62, 44);
            v142.TextSize = compact and 10 or 11;
        end;

        addTitlePill(0, "None", 0, Color3_fromRGB_ret2);

        for i, v in ipairs(v134) do
            addTitlePill(i, v.tier == 1 and "Ember" or (v.tier == 2 and "Starfire" or (v.tier == 4 and "Sovereign" or "Eclipse")), v.tier, v.accent);
        end;
    end;

    local v143 = v98 + (v130 + 6);

    if u96.inlineNotice then
        local Frame4 = Instance.new("Frame");
        Frame4.Name = "Notice";
        Frame4.BackgroundTransparency = 1;
        Frame4.BorderSizePixel = 0;
        Frame4.ZIndex = 6;
        Frame4.Parent = body;
        Frame4.BackgroundTransparency = 0;
        Frame4.BackgroundColor3 = Color3_fromRGB_ret4;
        local UICorner2 = Instance.new("UICorner");
        UICorner2.CornerRadius = UDim.new(0, 6);
        UICorner2.Parent = Frame4;
        Frame4.Position = UDim2.fromOffset(v97, v143);
        Frame4.Size = UDim2.new(1, -v97 * 2, 0, 22);
        local inlineNotice = u96.inlineNotice;
        local v144;

        if u96.inlineOk then
            v144 = Color3_fromRGB_ret14;
        else
            v144 = Color3_fromRGB_ret15;
        end;

        local TextLabel3 = Instance.new("TextLabel");
        TextLabel3.Name = "N";
        TextLabel3.BackgroundTransparency = 1;
        TextLabel3.FontFace = FONT_SEMI;
        TextLabel3.Text = inlineNotice;
        TextLabel3.TextSize = 11;
        TextLabel3.TextColor3 = v144;
        TextLabel3.TextStrokeTransparency = 1;
        TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel3.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel3.ZIndex = 7;
        TextLabel3.Parent = Frame4;
        TextLabel3.Position = UDim2.fromOffset(10, 0);
        TextLabel3.Size = UDim2.new(1, -20, 1, 0);
        TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
        v143 = v143 + 26;
    end;

    local bodyW = u96.bodyW;

    if not bodyW then
        if body.AbsoluteSize.X > 100 then
            bodyW = body.AbsoluteSize.X;
        else
            bodyW = compact and 360 or 780;
        end;
    end;

    local bodyH = u96.bodyH;

    if not bodyH then
        if body.AbsoluteSize.Y > 100 then
            bodyH = body.AbsoluteSize.Y;
        else
            bodyH = compact and 420 or 410;
        end;
    end;

    local v145, v146, v147, v148;

    if compact then
        local ScrollingFrame = Instance.new("ScrollingFrame");
        ScrollingFrame.Name = "ProfileScroll";
        ScrollingFrame.BackgroundTransparency = 1;
        ScrollingFrame.BorderSizePixel = 0;
        ScrollingFrame.Position = UDim2.fromOffset(v97, v143);
        ScrollingFrame.Size = UDim2.new(1, -v97 * 2, 1, -v143 - 6);
        ScrollingFrame.ScrollBarThickness = 5;
        ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y;
        ScrollingFrame.CanvasSize = UDim2.fromOffset(0, 0);
        ScrollingFrame.ZIndex = 5;
        ScrollingFrame.Parent = body;
        v145 = math.max(240, bodyW - v97 * 2 - 8);
        v146 = 382;
        v147 = Instance.new("Frame");
        v147.Name = "PaperDoll";
        v147.BackgroundTransparency = 1;
        v147.BorderSizePixel = 0;
        v147.ZIndex = 6;
        v147.Parent = ScrollingFrame;
        v147.BackgroundTransparency = 0;
        v147.BackgroundColor3 = Color3_fromRGB_ret3;
        local UICorner2 = Instance.new("UICorner");
        UICorner2.CornerRadius = UDim.new(0, 8);
        UICorner2.Parent = v147;
        v147.Position = UDim2.fromOffset(0, 0);
        v147.Size = UDim2.new(1, -8, 0, v146);
        v148 = Instance.new("Frame");
        v148.Name = "Inspector";
        v148.BackgroundTransparency = 1;
        v148.BorderSizePixel = 0;
        v148.ZIndex = 6;
        v148.Parent = ScrollingFrame;
        v148.BackgroundTransparency = 0;
        v148.BackgroundColor3 = Color3_fromRGB_ret3;
        local UICorner3 = Instance.new("UICorner");
        UICorner3.CornerRadius = UDim.new(0, 8);
        UICorner3.Parent = v148;
        v148.Position = UDim2.fromOffset(0, v146 + 8);
        v148.Size = UDim2.new(1, -8, 0, 480);
    else
        local Frame4 = Instance.new("Frame");
        Frame4.Name = "LoadoutSplit";
        Frame4.BackgroundTransparency = 1;
        Frame4.BorderSizePixel = 0;
        Frame4.ZIndex = 5;
        Frame4.Parent = body;
        Frame4.Position = UDim2.fromOffset(v97, v143);
        Frame4.Size = UDim2.new(1, -v97 * 2, 1, -v143 - 6);
        local v149 = math.floor((bodyW - v97 * 2) * 0.46) - 5;
        v145 = math.max(220, v149);
        v146 = math.max(240, bodyH - v143 - 6);
        v147 = Instance.new("Frame");
        v147.Name = "PaperDoll";
        v147.BackgroundTransparency = 1;
        v147.BorderSizePixel = 0;
        v147.ZIndex = 6;
        v147.Parent = Frame4;
        v147.BackgroundTransparency = 0;
        v147.BackgroundColor3 = Color3_fromRGB_ret3;
        local UICorner2 = Instance.new("UICorner");
        UICorner2.CornerRadius = UDim.new(0, 8);
        UICorner2.Parent = v147;
        v147.Position = UDim2.fromOffset(0, 0);
        v147.Size = UDim2.new(0.46, -5, 1, 0);
        v148 = Instance.new("Frame");
        v148.Name = "Inspector";
        v148.BackgroundTransparency = 1;
        v148.BorderSizePixel = 0;
        v148.ZIndex = 6;
        v148.Parent = Frame4;
        v148.BackgroundTransparency = 0;
        v148.BackgroundColor3 = Color3_fromRGB_ret3;
        local UICorner3 = Instance.new("UICorner");
        UICorner3.CornerRadius = UDim.new(0, 8);
        UICorner3.Parent = v148;
        v148.Position = UDim2.new(0.46, 5, 0, 0);
        v148.Size = UDim2.new(0.54, -5, 1, 0);
    end;

    v147.ClipsDescendants = true;
    local Frame4 = Instance.new("Frame");
    Frame4.Name = "StageHeader";
    Frame4.BackgroundTransparency = 1;
    Frame4.BorderSizePixel = 0;
    Frame4.ZIndex = 7;
    Frame4.Parent = v147;
    Frame4.Position = UDim2.fromOffset(10, 4);
    Frame4.Size = UDim2.new(1, -20, 0, 44);
    local v150 = typeof(u96.onOpenSkillTree) == "function";
    local TextLabel3 = Instance.new("TextLabel");
    TextLabel3.Name = "T";
    TextLabel3.BackgroundTransparency = 1;
    TextLabel3.FontFace = FONT_SEMI;
    TextLabel3.Text = "EQUIPMENT LOADOUT";
    TextLabel3.TextSize = 11;
    TextLabel3.TextColor3 = Color3_fromRGB_ret2;
    TextLabel3.TextStrokeTransparency = 1;
    TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel3.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel3.ZIndex = 8;
    TextLabel3.Parent = Frame4;
    TextLabel3.Size = UDim2.new(1, v150 and -186 or -96, 1, 0);
    TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;

    if v150 then
        local v151;

        if data and typeof(data.skillTree) == "table" then
            v151 = data.skillTree;
        else
            v151 = nil;
        end;

        local v152 = v151 and (tonumber(v151.upgradeable) or 0) or 0;
        local v153 = v152 <= 0 and "Skill Tree" or string.format("Skills +%d", v152);
        local v154;

        if v152 > 0 then
            v154 = Color3_fromRGB_ret13;
        else
            v154 = Color3_fromRGB_ret7;
        end;

        local _ = v152 > 0;

        local function u155() -- Line: 736
            -- upvalues: u96 (copy)
            if u96.onOpenSkillTree then
                u96.onOpenSkillTree();
            end;
        end;

        local u156, v157 = GameConsole.PixelButton(Frame4, "OpenSkillTree", v154);
        u156.Selectable = true;
        u156.ZIndex = 8;
        v157.ZIndex = 9;
        v157.Text = v153;
        v157.FontFace = InventoryChrome.FONT;
        u156.Activated:Connect(function() -- Line: 151
            -- upvalues: u156 (copy), GameAudio (ref), u155 (copy)
            if not u156.Interactable then
                return;
            end;

            GameAudio.Play("Click");
            u155();
        end);
        u156.AnchorPoint = Vector2.new(1, 0);
        u156.Position = UDim2.new(1, -92, 0, 0);
        u156.Size = UDim2.fromOffset(88, 44);
        v157.TextSize = 11;
    end;

    local function u158() -- Line: 745
        -- upvalues: remote (copy)
        remote:FireServer("autoGear");
    end;

    local u159, v160 = GameConsole.PixelButton(Frame4, "AutoGear", Color3_fromRGB_ret7);
    u159.Selectable = true;
    u159.ZIndex = 8;
    v160.ZIndex = 9;
    v160.Text = "Auto Gear";
    v160.FontFace = InventoryChrome.FONT;
    u159.Activated:Connect(function() -- Line: 151
        -- upvalues: u159 (copy), GameAudio (ref), u158 (copy)
        if not u159.Interactable then
            return;
        end;

        GameAudio.Play("Click");
        u158();
    end);
    u159.AnchorPoint = Vector2.new(1, 0);
    u159.Position = UDim2.fromScale(1, 0);
    u159.Size = UDim2.fromOffset(88, 44);
    v160.TextSize = 11;
    local math_max_ret = math.max(200, v145 - 16);
    local v161 = #v110.activeSets > 0 and 86 or 68;
    local math_max_ret2 = math.max(152, v146 - 50 - v161 - 6 - 8);
    local Frame5 = Instance.new("Frame");
    Frame5.Name = "Stage";
    Frame5.BackgroundTransparency = 1;
    Frame5.BorderSizePixel = 0;
    Frame5.ZIndex = 7;
    Frame5.Parent = v147;
    Frame5.BackgroundTransparency = 0;
    Frame5.BackgroundColor3 = Color3_fromRGB_ret4;
    local UICorner2 = Instance.new("UICorner");
    UICorner2.CornerRadius = UDim.new(0, 8);
    UICorner2.Parent = Frame5;
    Frame5.Position = UDim2.fromOffset(8, 50);
    Frame5.Size = UDim2.new(1, -16, 1, -(v161 + 50 + 6 + 8));
    Frame5.ClipsDescendants = true;
    local UIStroke2 = Instance.new("UIStroke");
    UIStroke2.Color = Color3.fromRGB(48, 108, 134);
    UIStroke2.Thickness = 1;
    UIStroke2.Transparency = 0.35;
    UIStroke2.Parent = Frame5;
    local Color3_fromRGB_ret16 = Color3.fromRGB(22, 76, 102);
    local Frame6 = Instance.new("Frame");
    Frame6.Name = "Pedestal";
    Frame6.BackgroundTransparency = 1;
    Frame6.BorderSizePixel = 0;
    Frame6.ZIndex = 8;
    Frame6.Parent = Frame5;
    Frame6.BackgroundTransparency = 0;
    Frame6.BackgroundColor3 = Color3_fromRGB_ret16;
    local UICorner3 = Instance.new("UICorner");
    UICorner3.CornerRadius = UDim.new(0, 99);
    UICorner3.Parent = Frame6;
    Frame6.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame6.Position = UDim2.fromScale(0.5, 0.82);
    local UDim2_fromOffset = UDim2.fromOffset;
    local math_round_ret = math.round(math_max_ret * 0.34);
    Frame6.Size = UDim2_fromOffset(math.clamp(math_round_ret, 76, 128), 16);
    Frame6.BackgroundTransparency = 0.35;
    local math_floor_ret = math.floor((math_max_ret2 - 8 - 8) / 3);
    local math_clamp_ret = math.clamp(math_floor_ret, 44, 52);
    local math_clamp_ret2 = math.clamp(math_clamp_ret + 10, 52, 62);
    local math_max_ret3 = math.max(96, math_max_ret - math_clamp_ret2 * 2 - 12 - 8);
    local math_min_ret = math.min(math_max_ret2 * 0.86, math_max_ret3 * 0.96);
    local math_round_ret2 = math.round(math_min_ret);
    local math_clamp_ret3 = math.clamp(math_round_ret2, 96, 210);
    local Frame7 = Instance.new("Frame");
    Frame7.Name = "TopianPortrait";
    Frame7.BackgroundTransparency = 1;
    Frame7.BorderSizePixel = 0;
    Frame7.ZIndex = 10;
    Frame7.Parent = Frame5;
    Frame7.ClipsDescendants = false;
    Frame7.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame7.Position = UDim2.fromScale(0.5, 0.5);
    Frame7.Size = UDim2.fromOffset(math_clamp_ret3, math_clamp_ret3);
    local Frame8 = Instance.new("Frame");
    Frame8.Name = "RigCanvas";
    Frame8.BackgroundTransparency = 1;
    Frame8.BorderSizePixel = 0;
    Frame8.ZIndex = 10;
    Frame8.Parent = Frame7;
    Frame8.AnchorPoint = Vector2.new(0.5, 0.5);
    local v162 = math_clamp_ret3 / 64;
    Frame8.Size = UDim2.fromOffset(TopianRig.CANVAS_PX * v162, TopianRig.CANVAS_PX * v162);
    Frame8.Position = UDim2.new(0.5, -Vector2_new_ret.X * v162, 0.5, -Vector2_new_ret.Y * v162);
    dressPaperDoll(ensureRig(state), Frame8, player, u108, u111 and 0 or (u120.iconId or 0));
    local Frame9 = Instance.new("Frame");
    Frame9.Name = "LeaderLines";
    Frame9.BackgroundTransparency = 1;
    Frame9.BorderSizePixel = 0;
    Frame9.ZIndex = 9;
    Frame9.Parent = Frame5;
    Frame9.Size = UDim2.fromScale(1, 1);
    local Frame10 = Instance.new("Frame");
    Frame10.Name = "AnchorDots";
    Frame10.BackgroundTransparency = 1;
    Frame10.BorderSizePixel = 0;
    Frame10.ZIndex = 13;
    Frame10.Parent = Frame5;
    Frame10.Size = UDim2.fromScale(1, 1);
    local Frame11 = Instance.new("Frame");
    Frame11.Name = "SlotsLayer";
    Frame11.BackgroundTransparency = 1;
    Frame11.BorderSizePixel = 0;
    Frame11.ZIndex = 14;
    Frame11.Parent = Frame5;
    Frame11.Size = UDim2.fromScale(1, 1);
    local math_floor_ret2 = math.floor((math_max_ret2 - (math_clamp_ret * 3 + 8)) * 0.5);
    local math_max_ret4 = math.max(4, math_floor_ret2);
    local v163 = v105[v100];
    local u164 = typeof(v163) == "table" and (tonumber(v163.level) or 0) or 1;

    local function renderSlotTile(u165: string, p166: number, p167: boolean) -- Line: 815
        -- upvalues: DungeonGearConfig (ref), u117 (copy), u111 (ref), u120 (copy), u108 (copy), DungeonConfig (ref), Color3_fromRGB_ret13 (ref), Color3_fromRGB_ret14 (ref), math_clamp_ret (copy), math_max_ret (copy), math_clamp_ret2 (copy), math_max_ret4 (copy), Frame11 (copy), Color3_fromRGB_ret3 (ref), u164 (copy), u102 (copy), u104 (copy), Color3_fromRGB_ret4 (ref), FONT_SEMI (ref), u96 (copy), Color3_fromRGB_ret (ref), Color3_fromRGB_ret2 (ref), GameAudio (ref), state (copy), math_clamp_ret3 (copy), math_max_ret2 (copy), drawLeaderLine (ref), Frame9 (copy), Frame10 (copy)
        local v168 = DungeonGearConfig.SLOTS[u165];

        if not v168 then
            return;
        end;

        local v169 = u117 == u165;
        local v170 = u165 == "hand";
        local v171;

        if v170 then
            v171 = u111 ~= nil;
        else
            v171 = v170;
        end;

        local v172;

        if v170 then
            v172 = v171 and 0 or (u120.iconId or 0);
        else
            v172 = u108[u165] or 0;
        end;

        local v173 = v172 > 0;
        local v174;

        if v170 or not v173 then
            v174 = nil;
        else
            v174 = DungeonGearConfig.GearOf(u165, v172);
        end;

        local v175;

        if v170 or not v173 then
            v175 = nil;
        else
            v175 = select(1, DungeonConfig.IntegratedWeaponOfItem(v172));
        end;

        local v176;

        if v169 then
            v176 = v168.accent;
        elseif v171 then
            v176 = Color3_fromRGB_ret13;
        elseif v175 then
            v176 = Color3_fromRGB_ret13;
        elseif v170 then
            v176 = u120.accent;
        elseif v174 then
            v176 = v174.accent;
        elseif v173 then
            v176 = Color3_fromRGB_ret14;
        else
            v176 = Color3.fromRGB(58, 114, 140);
        end;

        local v177;

        if v170 then
            v177 = math_clamp_ret * 2 + 4;
        else
            v177 = math_clamp_ret;
        end;

        local v178 = p167 and 6 or math_max_ret - 6 - math_clamp_ret2;
        local v179;

        if p167 then
            v179 = math_max_ret4 + (p166 - 1) * (math_clamp_ret + 4);
        elseif p166 == 1 then
            v179 = math_max_ret4;
        else
            v179 = math_max_ret4 + math_clamp_ret + 4;
        end;

        local v180;

        if v169 then
            v180 = Color3.fromRGB(28, 94, 124);
        else
            v180 = Color3_fromRGB_ret3;
        end;

        local Frame12 = Instance.new("Frame");
        Frame12.Name = "Slot_" .. u165;
        Frame12.BackgroundTransparency = 1;
        Frame12.BorderSizePixel = 0;
        Frame12.ZIndex = 14;
        Frame12.Parent = Frame11;
        Frame12.BackgroundTransparency = 0;
        Frame12.BackgroundColor3 = v180;
        local UICorner4 = Instance.new("UICorner");
        UICorner4.CornerRadius = UDim.new(0, 7);
        UICorner4.Parent = Frame12;
        Frame12.Position = UDim2.fromOffset(v178, v179);
        Frame12.Size = UDim2.fromOffset(math_clamp_ret2, v177);
        Frame12.ClipsDescendants = true;

        if v171 then
            Frame12.BackgroundTransparency = 0.25;
        end;

        local UIStroke3 = Instance.new("UIStroke");
        UIStroke3.Color = v176;
        UIStroke3.Thickness = v169 and 2 or 1.3;
        UIStroke3.Transparency = v169 and 0.08 or (v171 and 0.35 or (v173 and 0.08 or 0.45));
        UIStroke3.Parent = Frame12;
        local v181, v182;

        if v170 then
            v181 = 14;
            v182 = 27;
            local v183;

            if v171 then
                v183 = "VIA " .. string.upper(u111);
            elseif u120.maxLevel > 1 and u164 > 0 then
                v183 = "Lv." .. tostring(u164);
            elseif u120.kind == "firefly" then
                v183 = "E" .. tostring(u102);
            else
                v183 = u104 == "auto" and "AUTO" or "BASE";
            end;

            local Frame13 = Instance.new("Frame");
            Frame13.Name = "LvPill";
            Frame13.BackgroundTransparency = 1;
            Frame13.BorderSizePixel = 0;
            Frame13.ZIndex = 16;
            Frame13.Parent = Frame12;
            Frame13.BackgroundTransparency = 0;
            Frame13.BackgroundColor3 = Color3_fromRGB_ret4;
            local UICorner5 = Instance.new("UICorner");
            UICorner5.CornerRadius = UDim.new(0, 4);
            UICorner5.Parent = Frame13;
            Frame13.BackgroundTransparency = 0.15;
            Frame13.Position = UDim2.fromOffset(3, 2);
            Frame13.Size = UDim2.new(1, -6, 0, 12);
            local v184;

            if v171 then
                v184 = Color3_fromRGB_ret13;
            else
                v184 = u120.accent;
            end;

            local TextLabel4 = Instance.new("TextLabel");
            TextLabel4.Name = "L";
            TextLabel4.BackgroundTransparency = 1;
            TextLabel4.FontFace = FONT_SEMI;
            TextLabel4.Text = v183;
            TextLabel4.TextSize = 8;
            TextLabel4.TextColor3 = v184;
            TextLabel4.TextStrokeTransparency = 1;
            TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel4.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel4.ZIndex = 17;
            TextLabel4.Parent = Frame13;
            TextLabel4.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel4.Size = UDim2.fromScale(1, 1);
        else
            v181 = 1;
            v182 = 12;
        end;

        local Frame13 = Instance.new("Frame");
        Frame13.Name = "IconHolder";
        Frame13.BackgroundTransparency = 1;
        Frame13.BorderSizePixel = 0;
        Frame13.ZIndex = 15;
        Frame13.Parent = Frame12;
        Frame13.Position = UDim2.fromOffset(0, v181);
        Frame13.Size = UDim2.new(1, 0, 1, -v182);

        if v171 then
            local TextLabel4 = Instance.new("TextLabel");
            TextLabel4.Name = "LockedTag";
            TextLabel4.BackgroundTransparency = 1;
            TextLabel4.FontFace = FONT_SEMI;
            TextLabel4.Text = "LOCKED";
            TextLabel4.TextSize = 9;
            TextLabel4.TextColor3 = Color3_fromRGB_ret13;
            TextLabel4.TextStrokeTransparency = 1;
            TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel4.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel4.ZIndex = 15;
            TextLabel4.Parent = Frame13;
            TextLabel4.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel4.Size = UDim2.fromScale(1, 1);
        elseif v173 then
            local v185;

            if v170 then
                v185 = math.clamp(math_clamp_ret2 - 18, 28, 38);
            else
                v185 = math.clamp(math_clamp_ret - 14, 18, 30);
            end;

            u96.drawAtlasIcon(Frame13, v172, v185, 15);
        else
            local Color3_fromRGB_ret17 = Color3.fromRGB(110, 158, 180);
            local TextLabel4 = Instance.new("TextLabel");
            TextLabel4.Name = "Empty";
            TextLabel4.BackgroundTransparency = 1;
            TextLabel4.FontFace = FONT_SEMI;
            TextLabel4.Text = "+";
            TextLabel4.TextSize = 14;
            TextLabel4.TextColor3 = Color3_fromRGB_ret17;
            TextLabel4.TextStrokeTransparency = 1;
            TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel4.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel4.ZIndex = 15;
            TextLabel4.Parent = Frame13;
            TextLabel4.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel4.Size = UDim2.fromScale(1, 1);
        end;

        local Frame14 = Instance.new("Frame");
        Frame14.Name = "TagBg";
        Frame14.BackgroundTransparency = 1;
        Frame14.BorderSizePixel = 0;
        Frame14.ZIndex = 16;
        Frame14.Parent = Frame12;
        Frame14.BackgroundTransparency = 0;
        Frame14.BackgroundColor3 = Color3_fromRGB_ret4;
        local UICorner5 = Instance.new("UICorner");
        UICorner5.CornerRadius = UDim.new(0, 4);
        UICorner5.Parent = Frame14;
        Frame14.BackgroundTransparency = 0.15;
        Frame14.AnchorPoint = Vector2.new(0, 1);
        Frame14.Position = UDim2.new(0, 1, 1, -1);
        Frame14.Size = UDim2.new(1, -2, 0, 11);
        local v186;

        if v175 then
            v186 = v168.shortLabel .. " ★";
        else
            v186 = v168.shortLabel;
        end;

        local v187;

        if v169 then
            v187 = Color3_fromRGB_ret;
        elseif v171 then
            v187 = Color3_fromRGB_ret13;
        elseif v173 then
            v187 = v176;
        else
            v187 = Color3_fromRGB_ret2;
        end;

        local TextLabel4 = Instance.new("TextLabel");
        TextLabel4.Name = "Tag";
        TextLabel4.BackgroundTransparency = 1;
        TextLabel4.FontFace = FONT_SEMI;
        TextLabel4.Text = v186;
        TextLabel4.TextSize = math_clamp_ret < 42 and 8 or 9;
        TextLabel4.TextColor3 = v187;
        TextLabel4.TextStrokeTransparency = 1;
        TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel4.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel4.ZIndex = 17;
        TextLabel4.Parent = Frame14;
        TextLabel4.TextXAlignment = Enum.TextXAlignment.Center;
        TextLabel4.Size = UDim2.fromScale(1, 1);
        local TextButton = Instance.new("TextButton");
        TextButton.Name = "Hit_" .. u165;
        TextButton.BackgroundTransparency = 1;
        TextButton.Text = "";
        TextButton.Size = UDim2.fromScale(1, 1);
        TextButton.ZIndex = 18;
        TextButton.Parent = Frame12;
        TextButton.Activated:Connect(function() -- Line: 908
            -- upvalues: GameAudio (ref), state (ref), u165 (copy), u96 (ref)
            GameAudio.Play("Click");
            state.slot = u165;
            u96.onRerender();
        end);

        if p167 then
            v178 = v178 + math_clamp_ret2;
        end;

        local Vector2_new_ret2 = Vector2.new(v178, v179 + v177 * 0.5);
        local v188 = math_max_ret * 0.5 + (v168.anchor.X - 0.5) * math_clamp_ret3;
        local v189 = math_max_ret2 * 0.5 + (v168.anchor.Y - 0.5) * math_clamp_ret3;

        if v169 then
            v176 = v168.accent;
        elseif not v173 then
            v176 = Color3.fromRGB(78, 138, 166);
        end;

        drawLeaderLine(Frame9, Frame10, u165, Vector2_new_ret2, Vector2.new(v188, v189), p167, v176, v169 and 2 or (v173 and 1.5 or 1), v169 and 0.05 or (v173 and 0.35 or 0.68), 9, 13);
    end;

    for i, v in ipairs(u3) do
        renderSlotTile(v, i, true);
    end;

    for i, v in ipairs(u4) do
        renderSlotTile(v, i, false);
    end;

    local BASE = DungeonConfig.BASE;
    local v190;

    if data and typeof(data.skillTree) == "table" then
        v190 = data.skillTree;
    else
        v190 = nil;
    end;

    local ComputeBonuses = DungeonSkillTreeConfig.ComputeBonuses;
    local v191;

    if v190 and typeof(v190.ranks) == "table" then
        v191 = v190.ranks;
    else
        v191 = nil;
    end;

    local v192 = ComputeBonuses(v191);
    local v193;

    if data and typeof(data.combatSheet) == "table" then
        v193 = data.combatSheet;
    else
        v193 = DungeonSkillTreeConfig.ComputeCombatSheet(BASE, v110, v192, nil, nil);
    end;

    local Frame12 = Instance.new("Frame");
    Frame12.Name = "TotalStats";
    Frame12.BackgroundTransparency = 1;
    Frame12.BorderSizePixel = 0;
    Frame12.ZIndex = 7;
    Frame12.Parent = v147;
    Frame12.BackgroundTransparency = 0;
    Frame12.BackgroundColor3 = Color3_fromRGB_ret4;
    local UICorner4 = Instance.new("UICorner");
    UICorner4.CornerRadius = UDim.new(0, 6);
    UICorner4.Parent = Frame12;
    Frame12.AnchorPoint = Vector2.new(0, 1);
    Frame12.Position = UDim2.new(0, 8, 1, -8);
    Frame12.Size = UDim2.new(1, -16, 0, v161);
    local v194 = {
        {
            {
                k = "HP",
                v = u96.comma(v193.hp),
                c = Color3_fromRGB_ret14
            },
            {
                k = "ATK",
                v = u96.comma(v193.atk),
                c = Color3_fromRGB_ret
            },
            {
                k = "DEF",
                v = tostring(v193.def),
                c = Color3.fromRGB(165, 220, 255)
            },
            {
                k = "CRIT",
                v = v193.crit .. "%",
                c = Color3_fromRGB_ret13
            },
            {
                k = "CDMG",
                v = v193.cdmg .. "%",
                c = Color3_fromRGB_ret11
            }
        },
        {
            {
                k = "PEN",
                v = string.format("%d%%", (math.floor((v193.defIgnore or 0) * 100 + 0.5))),
                c = Color3.fromRGB(255, 118, 138)
            },
            {
                k = "BRK",
                v = string.format("+%d%%", v193.breakPct or 0),
                c = Color3_fromRGB_ret13
            },
            {
                k = "REACT",
                v = string.format("+%d%%", (math.floor((v193.reactionDmgPct or 0) * 100 + 0.5))),
                c = Color3_fromRGB_ret11
            },
            {
                k = "BLK",
                v = string.format("%d%%", v193.blockPct or 0),
                c = Color3.fromRGB(122, 214, 255)
            },
            {
                k = "PET+",
                v = string.format("+%d%%", (math.floor((v193.petDmgPct or 0) * 100 + 0.5))),
                c = Color3_fromRGB_ret14
            }
        }
    };

    for i, v in ipairs(v194) do
        local Frame13 = Instance.new("Frame");
        Frame13.Name = "Cells_" .. i;
        Frame13.BackgroundTransparency = 1;
        Frame13.BorderSizePixel = 0;
        Frame13.ZIndex = 8;
        Frame13.Parent = Frame12;
        Frame13.Position = UDim2.fromOffset(4, 3 + (i - 1) * 31);
        Frame13.Size = UDim2.new(1, -8, 0, 30);

        for i2, v2 in ipairs(v) do
            local v195 = "C_" .. v2.k;
            local Frame14 = Instance.new("Frame");
            Frame14.Name = v195;
            Frame14.BackgroundTransparency = 1;
            Frame14.BorderSizePixel = 0;
            Frame14.ZIndex = 9;
            Frame14.Parent = Frame13;
            Frame14.Position = UDim2.new((i2 - 1) / 5, 0, 0, 0);
            Frame14.Size = UDim2.new(0.2, 0, 1, 0);
            local k = v2.k;
            local TextLabel4 = Instance.new("TextLabel");
            TextLabel4.Name = "K";
            TextLabel4.BackgroundTransparency = 1;
            TextLabel4.FontFace = FONT_SEMI;
            TextLabel4.Text = k;
            TextLabel4.TextSize = 8;
            TextLabel4.TextColor3 = Color3_fromRGB_ret2;
            TextLabel4.TextStrokeTransparency = 1;
            TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel4.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel4.ZIndex = 9;
            TextLabel4.Parent = Frame14;
            TextLabel4.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel4.Position = UDim2.fromOffset(0, 0);
            TextLabel4.Size = UDim2.new(1, 0, 0, 11);
            local v3 = v2.v;
            local c = v2.c;
            local TextLabel5 = Instance.new("TextLabel");
            TextLabel5.Name = "V";
            TextLabel5.BackgroundTransparency = 1;
            TextLabel5.FontFace = FONT_SEMI;
            TextLabel5.Text = v3;
            TextLabel5.TextSize = 11;
            TextLabel5.TextColor3 = c;
            TextLabel5.TextStrokeTransparency = 1;
            TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel5.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel5.ZIndex = 9;
            TextLabel5.Parent = Frame14;
            TextLabel5.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel5.Position = UDim2.fromOffset(0, 12);
            TextLabel5.Size = UDim2.new(1, 0, 0, 16);
        end;
    end;

    if #v110.activeSets > 0 then
        local v196 = v110.activeSets[1];
        local string_format_ret2 = string.format("%s (%d pc): %s", v196.name, v196.count, v196.summary);
        local accent = v196.accent;
        local TextLabel4 = Instance.new("TextLabel");
        TextLabel4.Name = "SetLine";
        TextLabel4.BackgroundTransparency = 1;
        TextLabel4.FontFace = FONT_SEMI;
        TextLabel4.Text = string_format_ret2;
        TextLabel4.TextSize = 10;
        TextLabel4.TextColor3 = accent;
        TextLabel4.TextStrokeTransparency = 1;
        TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel4.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel4.ZIndex = 9;
        TextLabel4.Parent = Frame12;
        TextLabel4.Position = UDim2.fromOffset(8, 66);
        TextLabel4.Size = UDim2.new(1, -16, 0, 18);
        TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
    end;

    local activePet = u96.activePet;

    if not activePet then
        if data and typeof(data.activePet) == "table" then
            activePet = data.activePet;
        else
            activePet = nil;
        end;
    end;

    if u117 == "hand" then
        local UIStroke3 = Instance.new("UIStroke");
        UIStroke3.Color = weaponInfoOf(u116).accent;
        UIStroke3.Thickness = 1.5;
        UIStroke3.Transparency = 0.28;
        UIStroke3.Parent = v148;
        local Frame13 = Instance.new("Frame");
        Frame13.Name = "WepHead";
        Frame13.BackgroundTransparency = 1;
        Frame13.BorderSizePixel = 0;
        Frame13.ZIndex = 7;
        Frame13.Parent = v148;
        Frame13.Position = UDim2.fromOffset(10, 4);
        Frame13.Size = UDim2.new(1, -20, 0, 44);
        local TextLabel4 = Instance.new("TextLabel");
        TextLabel4.Name = "H";
        TextLabel4.BackgroundTransparency = 1;
        TextLabel4.FontFace = FONT_SEMI;
        TextLabel4.Text = "WEAPON · DUNGEON WEAPON";
        TextLabel4.TextSize = 11;
        TextLabel4.TextColor3 = Color3_fromRGB_ret2;
        TextLabel4.TextStrokeTransparency = 1;
        TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel4.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel4.ZIndex = 8;
        TextLabel4.Parent = Frame13;
        TextLabel4.Size = UDim2.new(1, -92, 1, 0);
        local v197 = u111 ~= nil;
        local v198;

        if u104 == "auto" then
            v198 = not v197;
        else
            v198 = false;
        end;

        local v199;

        if v197 then
            v199 = Color3_fromRGB_ret4;
        elseif v198 then
            v199 = Color3_fromRGB_ret8;
        else
            v199 = Color3_fromRGB_ret7;
        end;

        local function u200() -- Line: 1007
            -- upvalues: remote (copy)
            remote:FireServer("setWeapon", "auto");
        end;

        local u201, v202 = GameConsole.PixelButton(Frame13, "AutoBtn", v199);
        u201.Selectable = true;
        u201.ZIndex = 8;
        v202.ZIndex = 9;
        v202.Text = v197 and "Locked" or (v198 and "Auto: ON" or "Auto");
        v202.FontFace = InventoryChrome.FONT;
        u201.Activated:Connect(function() -- Line: 151
            -- upvalues: u201 (copy), GameAudio (ref), u200 (copy)
            if not u201.Interactable then
                return;
            end;

            GameAudio.Play("Click");
            u200();
        end);
        u201.Interactable = not v197;
        u201.AnchorPoint = Vector2.new(1, 0);
        u201.Position = UDim2.fromScale(1, 0);
        u201.Size = UDim2.fromOffset(84, 44);
        v202.TextSize = 11;
        local v203;

        if v197 then
            local string_upper_ret = string.upper(u111);
            local Frame14 = Instance.new("Frame");
            Frame14.Name = "LockBanner";
            Frame14.BackgroundTransparency = 1;
            Frame14.BorderSizePixel = 0;
            Frame14.ZIndex = 7;
            Frame14.Parent = v148;
            Frame14.BackgroundTransparency = 0;
            Frame14.BackgroundColor3 = Color3_fromRGB_ret4;
            local UICorner5 = Instance.new("UICorner");
            UICorner5.CornerRadius = UDim.new(0, 6);
            UICorner5.Parent = Frame14;
            Frame14.Position = UDim2.fromOffset(10, 50);
            Frame14.Size = UDim2.new(1, -20, 0, 46);
            local UIStroke4 = Instance.new("UIStroke");
            UIStroke4.Color = Color3_fromRGB_ret13;
            UIStroke4.Thickness = 1.2;
            UIStroke4.Transparency = 0.25;
            UIStroke4.Parent = Frame14;
            local string_format_ret2 = string.format("Locked by %s in %s", v112 or "Integrated Weapon", string_upper_ret);
            local TextLabel5 = Instance.new("TextLabel");
            TextLabel5.Name = "Txt";
            TextLabel5.BackgroundTransparency = 1;
            TextLabel5.FontFace = FONT_SEMI;
            TextLabel5.Text = string_format_ret2;
            TextLabel5.TextSize = 10;
            TextLabel5.TextColor3 = Color3_fromRGB_ret13;
            TextLabel5.TextStrokeTransparency = 1;
            TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel5.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel5.ZIndex = 8;
            TextLabel5.Parent = Frame14;
            TextLabel5.Position = UDim2.fromOffset(8, 0);
            TextLabel5.Size = UDim2.new(1, -94, 1, 0);
            TextLabel5.TextTruncate = Enum.TextTruncate.AtEnd;

            local function u204() -- Line: 1033
                -- upvalues: state (copy), u111 (ref), u96 (copy)
                state.slot = u111;
                u96.onRerender();
            end;

            local u205, v206 = GameConsole.PixelButton(Frame14, "OpenSlot", Color3_fromRGB_ret7);
            u205.Selectable = true;
            u205.ZIndex = 8;
            v206.ZIndex = 9;
            v206.Text = "Open " .. string_upper_ret;
            v206.FontFace = InventoryChrome.FONT;
            u205.Activated:Connect(function() -- Line: 151
                -- upvalues: u205 (copy), GameAudio (ref), u204 (copy)
                if not u205.Interactable then
                    return;
                end;

                GameAudio.Play("Click");
                u204();
            end);
            u205.AnchorPoint = Vector2.new(1, 0.5);
            u205.Position = UDim2.new(1, -4, 0.5, 0);
            u205.Size = UDim2.fromOffset(80, 44);
            v206.TextSize = 10;
            v203 = 100;
        else
            v203 = 50;
        end;

        local ScrollingFrame = Instance.new("ScrollingFrame");
        ScrollingFrame.Name = "WepStrip";
        ScrollingFrame.BackgroundTransparency = 1;
        ScrollingFrame.BorderSizePixel = 0;
        ScrollingFrame.Position = UDim2.fromOffset(10, v203);
        ScrollingFrame.Size = UDim2.new(1, -20, 0, 54);
        ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.X;
        ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.X;
        ScrollingFrame.CanvasSize = UDim2.fromOffset(0, 0);
        ScrollingFrame.ScrollBarThickness = 3;
        ScrollingFrame.ZIndex = 7;
        ScrollingFrame.Parent = v148;
        local UIListLayout = Instance.new("UIListLayout");
        UIListLayout.FillDirection = Enum.FillDirection.Horizontal;
        UIListLayout.Padding = UDim.new(0, 6);
        UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
        UIListLayout.Parent = ScrollingFrame;

        for i, v in ipairs(DungeonConfig.HAND_WEAPON_ORDER) do
            local v207 = weaponInfoOf(v);
            local v208 = DungeonConfig.WeaponByKey(v207.key);
            local v209 = DungeonConfig.WeaponElement(v208);
            local v210 = v105[v];
            local v211;

            if v == "blade" then
                v211 = true;
            elseif typeof(v210) == "table" then
                v211 = v210.owned == true;
            else
                v211 = false;
            end;

            local v212 = v100 == v;
            local v213 = u116 == v;
            local v214;

            if v213 then
                v214 = Color3.fromRGB(24, 82, 108);
            else
                v214 = Color3_fromRGB_ret4;
            end;

            local Frame14 = Instance.new("Frame");
            Frame14.Name = "WC_" .. v;
            Frame14.BackgroundTransparency = 1;
            Frame14.BorderSizePixel = 0;
            Frame14.ZIndex = 8;
            Frame14.Parent = ScrollingFrame;
            Frame14.BackgroundTransparency = 0;
            Frame14.BackgroundColor3 = v214;
            local UICorner5 = Instance.new("UICorner");
            UICorner5.CornerRadius = UDim.new(0, 6);
            UICorner5.Parent = Frame14;
            Frame14.LayoutOrder = i;
            Frame14.Size = UDim2.fromOffset(152, 48);

            if not v211 then
                Frame14.BackgroundTransparency = 0.25;
            end;

            local UIStroke4 = Instance.new("UIStroke");
            local v215;

            if v213 then
                v215 = v207.accent;
            elseif v212 then
                v215 = Color3_fromRGB_ret14;
            else
                v215 = Color3.fromRGB(54, 102, 126);
            end;

            UIStroke4.Color = v215;
            UIStroke4.Thickness = v213 and 2 or 1.1;
            UIStroke4.Parent = Frame14;
            local Frame15 = Instance.new("Frame");
            Frame15.Name = "Ic";
            Frame15.BackgroundTransparency = 1;
            Frame15.BorderSizePixel = 0;
            Frame15.ZIndex = 9;
            Frame15.Parent = Frame14;
            Frame15.BackgroundTransparency = 0;
            Frame15.BackgroundColor3 = Color3_fromRGB_ret3;
            local UICorner6 = Instance.new("UICorner");
            UICorner6.CornerRadius = UDim.new(0, 5);
            UICorner6.Parent = Frame15;
            Frame15.Position = UDim2.fromOffset(5, 7);
            Frame15.Size = UDim2.fromOffset(34, 34);
            u96.drawAtlasIcon(Frame15, v207.iconId, 28, 10);
            local name = v207.name;
            local v216;

            if v211 then
                v216 = Color3_fromRGB_ret;
            else
                v216 = Color3_fromRGB_ret2;
            end;

            local TextLabel5 = Instance.new("TextLabel");
            TextLabel5.Name = "N";
            TextLabel5.BackgroundTransparency = 1;
            TextLabel5.FontFace = FONT_SEMI;
            TextLabel5.Text = name;
            TextLabel5.TextSize = 10;
            TextLabel5.TextColor3 = v216;
            TextLabel5.TextStrokeTransparency = 1;
            TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel5.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel5.ZIndex = 9;
            TextLabel5.Parent = Frame14;
            TextLabel5.Position = UDim2.fromOffset(44, 4);
            TextLabel5.Size = UDim2.new(1, -48, 0, 16);
            TextLabel5.TextTruncate = Enum.TextTruncate.AtEnd;
            local v217 = drawElemPill(Frame14, "ElPill", v209, 20, 9, true);
            v217.Position = UDim2.fromOffset(44, 23);
            v217.Size = UDim2.fromOffset(50, 20);
            local v218;

            if v212 then
                v218 = Color3_fromRGB_ret14;
            elseif v211 then
                v218 = v207.accent;
            else
                v218 = Color3.fromRGB(130, 162, 178);
            end;

            local TextLabel6 = Instance.new("TextLabel");
            TextLabel6.Name = "S";
            TextLabel6.BackgroundTransparency = 1;
            TextLabel6.FontFace = FONT_SEMI;
            TextLabel6.Text = v212 and "ACTIVE" or (v211 and "OWNED" or "LOCKED");
            TextLabel6.TextSize = 9;
            TextLabel6.TextColor3 = v218;
            TextLabel6.TextStrokeTransparency = 1;
            TextLabel6.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel6.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel6.ZIndex = 9;
            TextLabel6.Parent = Frame14;
            TextLabel6.Position = UDim2.fromOffset(98, 25);
            TextLabel6.Size = UDim2.new(1, -102, 0, 16);
            TextLabel6.TextTruncate = Enum.TextTruncate.AtEnd;
            local TextButton = Instance.new("TextButton");
            TextButton.BackgroundTransparency = 1;
            TextButton.Text = "";
            TextButton.Size = UDim2.fromScale(1, 1);
            TextButton.ZIndex = 12;
            TextButton.Parent = Frame14;
            TextButton.Activated:Connect(function() -- Line: 1100
                -- upvalues: GameAudio (ref), u96 (copy), v (copy)
                GameAudio.Play("Click");
                u96.onSelectWeapon(v);
                u96.onRerender();
            end);
        end;

        local v219 = weaponInfoOf(u116);
        local v220 = DungeonConfig.WeaponByKey(v219.key);
        local v221 = DungeonConfig.WeaponElement(v220);
        local v222 = elementVisual(v221);
        local v223 = v105[u116];
        local v224;

        if u116 == "blade" then
            v224 = true;
        elseif typeof(v223) == "table" then
            v224 = v223.owned == true;
        else
            v224 = false;
        end;

        local v225;

        if typeof(v223) == "table" then
            v225 = tonumber(v223.level) or 0;
        else
            v225 = u116 == "blade" and 1 or 0;
        end;

        local v226 = v100 == u116;
        local v227 = u104 == u116;
        local v228;

        if v219.sp then
            local v229;

            if v224 and v225 > 0 then
                v229 = v225;
            else
                v229 = v219.maxLevel;
            end;

            v228 = math.clamp(v229, 1, v219.maxLevel);
        else
            v228 = 1;
        end;

        local v230 = v203 + 56;
        local name = v219.name;
        local TextLabel5 = Instance.new("TextLabel");
        TextLabel5.Name = "WTitle";
        TextLabel5.BackgroundTransparency = 1;
        TextLabel5.FontFace = FONT;
        TextLabel5.Text = name;
        TextLabel5.TextSize = 15;
        TextLabel5.TextColor3 = Color3_fromRGB_ret;
        TextLabel5.TextStrokeTransparency = 1;
        TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel5.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel5.ZIndex = 7;
        TextLabel5.Parent = v148;
        TextLabel5.Position = UDim2.fromOffset(12, v230);
        TextLabel5.Size = UDim2.new(1, -116, 0, 22);
        TextLabel5.TextTruncate = Enum.TextTruncate.AtEnd;
        local v231 = drawElemPill(v148, "WepElemPill", v221, 22, 8, false);
        v231.AnchorPoint = Vector2.new(1, 0);
        v231.Position = UDim2.new(1, -12, 0, v230);
        v231.Size = UDim2.fromOffset(92, 22);
        local v232;

        if v219.kind == "firefly" then
            v232 = string.format("E%d / E6    Upgrade in Exclusive", u102);
        elseif v219.sp then
            if v219.maxLevel > 1 then
                if v224 then
                    v232 = string.format("%s · Owned Lv.%d / %d", v219.role, v225, v219.maxLevel);
                else
                    v232 = string.format("%s · Preview Lv.%d (%s)", v219.role, v228, v219.source);
                end;
            elseif v224 then
                v232 = string.format("%s · Owned (%s)", v219.role, v219.source);
            else
                v232 = string.format("%s · %s", v219.role, v219.source);
            end;
        else
            v232 = string.format("%s · %s", v219.role, v219.source);
        end;

        local accent = v219.accent;
        local TextLabel6 = Instance.new("TextLabel");
        TextLabel6.Name = "WSub";
        TextLabel6.BackgroundTransparency = 1;
        TextLabel6.FontFace = FONT_MEDIUM;
        TextLabel6.Text = v232;
        TextLabel6.TextSize = 11;
        TextLabel6.TextColor3 = accent;
        TextLabel6.TextStrokeTransparency = 1;
        TextLabel6.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel6.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel6.ZIndex = 7;
        TextLabel6.Parent = v148;
        TextLabel6.Position = UDim2.fromOffset(12, v230 + 22);
        TextLabel6.Size = UDim2.new(1, -24, 0, 15);
        TextLabel6.TextTruncate = Enum.TextTruncate.AtEnd;
        local Frame14 = Instance.new("Frame");
        Frame14.Name = "BestReactions";
        Frame14.BackgroundTransparency = 1;
        Frame14.BorderSizePixel = 0;
        Frame14.ZIndex = 7;
        Frame14.Parent = v148;
        Frame14.BackgroundTransparency = 0;
        Frame14.BackgroundColor3 = Color3_fromRGB_ret4;
        local UICorner5 = Instance.new("UICorner");
        UICorner5.CornerRadius = UDim.new(0, 4);
        UICorner5.Parent = Frame14;
        Frame14.Position = UDim2.fromOffset(12, v230 + 39);
        Frame14.Size = UDim2.new(1, -24, 0, 20);
        local color = v222.color;
        local Frame15 = Instance.new("Frame");
        Frame15.Name = "Bar";
        Frame15.BackgroundTransparency = 1;
        Frame15.BorderSizePixel = 0;
        Frame15.ZIndex = 8;
        Frame15.Parent = Frame14;
        Frame15.BackgroundTransparency = 0;
        Frame15.BackgroundColor3 = color;
        Frame15.Size = UDim2.new(0, 3, 1, 0);
        local v233 = drawElemIcon(Frame14, v221, 14, 8);
        v233.AnchorPoint = Vector2.new(0, 0.5);
        v233.Position = UDim2.new(0, 7, 0.5, 0);
        local WeaponReactionHint = DungeonConfig.WeaponReactionHint;
        local v234;

        if typeof(WeaponReactionHint) == "function" then
            local v235;
            v235, v234 = pcall(WeaponReactionHint, v221);

            if not (v235 and (typeof(v234) == "string" and v234 ~= "")) then
                v234 = "Best Reactions: " .. (u30[v221] or "Pair with a Battle Pet to trigger Elemental Reactions.");
            end;
        else
            v234 = "Best Reactions: " .. (u30[v221] or "Pair with a Battle Pet to trigger Elemental Reactions.");
        end;

        local TextLabel7 = Instance.new("TextLabel");
        TextLabel7.Name = "Txt";
        TextLabel7.BackgroundTransparency = 1;
        TextLabel7.FontFace = FONT_MEDIUM;
        TextLabel7.Text = v234;
        TextLabel7.TextSize = 10;
        TextLabel7.TextColor3 = Color3_fromRGB_ret13;
        TextLabel7.TextStrokeTransparency = 1;
        TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel7.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel7.ZIndex = 8;
        TextLabel7.Parent = Frame14;
        TextLabel7.Position = UDim2.fromOffset(25, 0);
        TextLabel7.Size = UDim2.new(1, -30, 1, 0);
        TextLabel7.TextTruncate = Enum.TextTruncate.AtEnd;
        local v236 = not v219.sp and "1.00x" or string.format("%.2fx", v219.sp.dmgMultByLevel[v228] or 1);
        local v237 = not v219.sp and "+0%" or string.format("+%d%%", v219.sp.critBonusByLevel[v228] or 0);
        local v238 = not v219.sp and "+0%" or string.format("+%d%%", v219.sp.cdmgBonusByLevel[v228] or 0);
        local v239 = not v219.sp and "Pet Burst" or string.format("%.1fs", v219.sp.specialCooldownByLevel[v228] or 0);
        local Frame16 = Instance.new("Frame");
        Frame16.Name = "WeaponStats4";
        Frame16.BackgroundTransparency = 1;
        Frame16.BorderSizePixel = 0;
        Frame16.ZIndex = 7;
        Frame16.Parent = v148;
        Frame16.BackgroundTransparency = 0;
        Frame16.BackgroundColor3 = Color3_fromRGB_ret5;
        local UICorner6 = Instance.new("UICorner");
        UICorner6.CornerRadius = UDim.new(0, 5);
        UICorner6.Parent = Frame16;
        Frame16.Position = UDim2.fromOffset(12, v230 + 62);
        Frame16.Size = UDim2.new(1, -24, 0, 36);

        for i, v in ipairs({
            {
                k = "ATK MULT",
                v = v236,
                c = Color3_fromRGB_ret
            },
            {
                k = "CRIT",
                v = v237,
                c = Color3_fromRGB_ret13
            },
            {
                k = "CDMG",
                v = v238,
                c = Color3_fromRGB_ret11
            },
            {
                k = "[R] CD",
                v = v239,
                c = Color3_fromRGB_ret14
            }
        }) do
            local Frame17 = Instance.new("Frame");
            Frame17.Name = "WS_" .. i;
            Frame17.BackgroundTransparency = 1;
            Frame17.BorderSizePixel = 0;
            Frame17.ZIndex = 8;
            Frame17.Parent = Frame16;
            Frame17.Position = UDim2.new((i - 1) * 0.25, 0, 0, 0);
            Frame17.Size = UDim2.new(0.25, 0, 1, 0);
            local k = v.k;
            local TextLabel8 = Instance.new("TextLabel");
            TextLabel8.Name = "K";
            TextLabel8.BackgroundTransparency = 1;
            TextLabel8.FontFace = FONT_SEMI;
            TextLabel8.Text = k;
            TextLabel8.TextSize = 9;
            TextLabel8.TextColor3 = Color3_fromRGB_ret2;
            TextLabel8.TextStrokeTransparency = 1;
            TextLabel8.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel8.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel8.ZIndex = 9;
            TextLabel8.Parent = Frame17;
            TextLabel8.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel8.Position = UDim2.fromOffset(0, 2);
            TextLabel8.Size = UDim2.new(1, 0, 0, 13);
            local v2 = v.v;
            local c = v.c;
            local TextLabel9 = Instance.new("TextLabel");
            TextLabel9.Name = "V";
            TextLabel9.BackgroundTransparency = 1;
            TextLabel9.FontFace = FONT;
            TextLabel9.Text = v2;
            TextLabel9.TextSize = 11;
            TextLabel9.TextColor3 = c;
            TextLabel9.TextStrokeTransparency = 1;
            TextLabel9.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel9.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel9.ZIndex = 9;
            TextLabel9.Parent = Frame17;
            TextLabel9.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel9.Position = UDim2.fromOffset(0, 16);
            TextLabel9.Size = UDim2.new(1, 0, 0, 18);
        end;

        local v240 = v230 + 102;
        local Frame17 = Instance.new("Frame");
        Frame17.Name = "Kit";
        Frame17.BackgroundTransparency = 1;
        Frame17.BorderSizePixel = 0;
        Frame17.ZIndex = 7;
        Frame17.Parent = v148;
        Frame17.BackgroundTransparency = 0;
        Frame17.BackgroundColor3 = Color3_fromRGB_ret4;
        local UICorner7 = Instance.new("UICorner");
        UICorner7.CornerRadius = UDim.new(0, 6);
        UICorner7.Parent = Frame17;
        Frame17.Position = UDim2.fromOffset(12, v240);
        Frame17.Size = UDim2.new(1, -24, 1, -v240 - 54);
        local ScrollingFrame2 = Instance.new("ScrollingFrame");
        ScrollingFrame2.Name = "KitScroll";
        ScrollingFrame2.BackgroundTransparency = 1;
        ScrollingFrame2.BorderSizePixel = 0;
        ScrollingFrame2.Size = UDim2.fromScale(1, 1);
        ScrollingFrame2.ScrollBarThickness = 3;
        ScrollingFrame2.AutomaticCanvasSize = Enum.AutomaticSize.Y;
        ScrollingFrame2.CanvasSize = UDim2.fromOffset(0, 0);
        ScrollingFrame2.ZIndex = 8;
        ScrollingFrame2.Parent = Frame17;
        local UIListLayout2 = Instance.new("UIListLayout");
        UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder;
        UIListLayout2.Padding = UDim.new(0, 5);
        UIListLayout2.Parent = ScrollingFrame2;
        local UIPadding = Instance.new("UIPadding");
        UIPadding.PaddingTop = UDim.new(0, 6);
        UIPadding.PaddingBottom = UDim.new(0, 10);
        UIPadding.PaddingLeft = UDim.new(0, 10);
        UIPadding.PaddingRight = UDim.new(0, 10);
        UIPadding.Parent = ScrollingFrame2;

        local function addKitRow(p241: number, p242: string, p243, p244: string) -- Line: 1207
            -- upvalues: ScrollingFrame2 (copy), FONT_SEMI (ref), Color3_fromRGB_ret2 (ref), FONT_MEDIUM (ref)
            local Frame18 = Instance.new("Frame");
            Frame18.Name = "Row_" .. p241;
            Frame18.BackgroundTransparency = 1;
            Frame18.BorderSizePixel = 0;
            Frame18.ZIndex = 8;
            Frame18.Parent = ScrollingFrame2;
            Frame18.LayoutOrder = p241;
            Frame18.Size = UDim2.new(1, 0, 0, 0);
            Frame18.AutomaticSize = Enum.AutomaticSize.Y;
            local UIListLayout3 = Instance.new("UIListLayout");
            UIListLayout3.SortOrder = Enum.SortOrder.LayoutOrder;
            UIListLayout3.Padding = UDim.new(0, 1);
            UIListLayout3.Parent = Frame18;
            local TextLabel8 = Instance.new("TextLabel");
            TextLabel8.Name = "Tag";
            TextLabel8.BackgroundTransparency = 1;
            TextLabel8.FontFace = FONT_SEMI;
            TextLabel8.Text = p242;
            TextLabel8.TextSize = 11;
            TextLabel8.TextColor3 = p243;
            TextLabel8.TextStrokeTransparency = 1;
            TextLabel8.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel8.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel8.ZIndex = 9;
            TextLabel8.Parent = Frame18;
            TextLabel8.LayoutOrder = 1;
            TextLabel8.Size = UDim2.new(1, 0, 0, 14);
            local TextLabel9 = Instance.new("TextLabel");
            TextLabel9.Name = "Desc";
            TextLabel9.BackgroundTransparency = 1;
            TextLabel9.FontFace = FONT_MEDIUM;
            TextLabel9.Text = p244;
            TextLabel9.TextSize = 11;
            TextLabel9.TextColor3 = Color3_fromRGB_ret2;
            TextLabel9.TextStrokeTransparency = 1;
            TextLabel9.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel9.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel9.ZIndex = 9;
            TextLabel9.Parent = Frame18;
            TextLabel9.LayoutOrder = 2;
            TextLabel9.TextWrapped = true;
            TextLabel9.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel9.Size = UDim2.new(1, 0, 0, 0);
            TextLabel9.AutomaticSize = Enum.AutomaticSize.Y;
        end;

        addKitRow(1, "[F / Click] Basic Combo", Color3_fromRGB_ret, v219.comboSummary);
        addKitRow(2, not v219.sp and "[R] Weapon Special" or "[R] Special · " .. v219.specialName, v219.accent, not v219.sp and "Equip a Special Weapon to unlock [R]. Battle Pets use [1-3 / X] Swap, [E] Skill & [T] Burst." or v219.specialSummary);

        if v219.passiveSummary then
            addKitRow(3, "Trait / Passive", Color3_fromRGB_ret13, v219.passiveSummary);
        end;

        if v219.kind == "firefly" then
            addKitRow(4, "Sword Eidolons", v219.accent, "Wear with Blade or Auto. In Exclusive, spend one spare E0 sword per upgrade. The rank stays with the sword.");

            for i, v in ipairs({ "Burning Resolve. Ignore 25% DEF and gain 30% Break Effect.", "Rebirth in Flames. Each sword Break extends SAM by 2s, up to 8s.", "Blazing Horizon. Basic attacks and Sweep deal 40% more direct damage.", "A Fleeting Dream. SAM takes 35% less hit damage and heals 10% HP per sword Break.", "Scorched Earth. Each dive triggers eight blasts and six ground fire ticks.", "I Shall Set the Seas Ablaze. Double SAM Super Break damage. Two phantom dives each deal 60% of the main impact." }) do
                local v245 = i <= u102;
                local string_format_ret2 = string.format("E%d   %s", i, v245 and "Active" or "Locked");
                local v246;

                if v245 then
                    v246 = Color3_fromRGB_ret14;
                else
                    v246 = Color3_fromRGB_ret13;
                end;

                addKitRow(4 + i, string_format_ret2, v246, v);
            end;
        end;

        local Frame18 = Instance.new("Frame");
        Frame18.Name = "PetSynergyCard";
        Frame18.BackgroundTransparency = 1;
        Frame18.BorderSizePixel = 0;
        Frame18.ZIndex = 8;
        Frame18.Parent = ScrollingFrame2;
        Frame18.BackgroundTransparency = 0;
        Frame18.BackgroundColor3 = Color3_fromRGB_ret6;
        local UICorner8 = Instance.new("UICorner");
        UICorner8.CornerRadius = UDim.new(0, 5);
        UICorner8.Parent = Frame18;
        Frame18.LayoutOrder = 11;
        Frame18.Size = UDim2.new(1, 0, 0, 0);
        Frame18.AutomaticSize = Enum.AutomaticSize.Y;
        local v247;

        if activePet and (typeof(activePet.element) == "string" and activePet.element ~= "") then
            v247 = activePet.element;
        else
            v247 = nil;
        end;

        local v248;

        if v247 and (typeof(v247) == "string" and v247 ~= "") then
            local ElementalResonance = DungeonConfig.ElementalResonance;

            if typeof(ElementalResonance) == "function" then
                local v249;
                v249, v248 = pcall(ElementalResonance, v221, v247);

                if not v249 or typeof(v248) ~= "table" then
                    v248 = nil;
                end;
            else
                v248 = nil;
            end;
        else
            v248 = nil;
        end;

        local v250;

        if v248 and typeof(v248.color) == "Color3" then
            v250 = v248.color;
        elseif v247 then
            v250 = elementVisual(v247).color;
        else
            v250 = Color3.fromRGB(72, 128, 152);
        end;

        local Frame19 = Instance.new("Frame");
        Frame19.Name = "Accent";
        Frame19.BackgroundTransparency = 1;
        Frame19.BorderSizePixel = 0;
        Frame19.ZIndex = 9;
        Frame19.Parent = Frame18;
        Frame19.BackgroundTransparency = 0;
        Frame19.BackgroundColor3 = v250;
        Frame19.Size = UDim2.new(0, 3, 1, 0);
        local Frame20 = Instance.new("Frame");
        Frame20.Name = "Inner";
        Frame20.BackgroundTransparency = 1;
        Frame20.BorderSizePixel = 0;
        Frame20.ZIndex = 9;
        Frame20.Parent = Frame18;
        Frame20.Position = UDim2.fromOffset(9, 0);
        Frame20.Size = UDim2.new(1, -15, 0, 0);
        Frame20.AutomaticSize = Enum.AutomaticSize.Y;
        local UIPadding2 = Instance.new("UIPadding");
        UIPadding2.PaddingTop = UDim.new(0, 6);
        UIPadding2.PaddingBottom = UDim.new(0, 6);
        UIPadding2.Parent = Frame20;
        local UIListLayout3 = Instance.new("UIListLayout");
        UIListLayout3.SortOrder = Enum.SortOrder.LayoutOrder;
        UIListLayout3.Padding = UDim.new(0, 4);
        UIListLayout3.Parent = Frame20;
        local Frame21 = Instance.new("Frame");
        Frame21.Name = "Head";
        Frame21.BackgroundTransparency = 1;
        Frame21.BorderSizePixel = 0;
        Frame21.ZIndex = 10;
        Frame21.Parent = Frame20;
        Frame21.LayoutOrder = 1;
        Frame21.Size = UDim2.new(1, 0, 0, 18);
        local TextLabel8 = Instance.new("TextLabel");
        TextLabel8.Name = "T";
        TextLabel8.BackgroundTransparency = 1;
        TextLabel8.FontFace = FONT_SEMI;
        TextLabel8.Text = "BATTLE PET SYNERGY";
        TextLabel8.TextSize = 10;
        TextLabel8.TextColor3 = Color3_fromRGB_ret13;
        TextLabel8.TextStrokeTransparency = 1;
        TextLabel8.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel8.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel8.ZIndex = 10;
        TextLabel8.Parent = Frame21;
        TextLabel8.Size = UDim2.new(0.55, 0, 1, 0);

        if activePet and v247 then
            local v251;

            if v248 and (typeof(v248.shortBonus) == "string" and v248.shortBonus ~= "") then
                v251 = v248.shortBonus;
            else
                v251 = (not v248 or typeof(v248.name) ~= "string") and "ACTIVE ASSIST" or v248.name;
            end;

            local v252;

            if v248 and typeof(v248.color) == "Color3" then
                v252 = v248.color;
            else
                v252 = Color3_fromRGB_ret13;
            end;

            local v253;

            if v252.R * 0.299 + v252.G * 0.587 + v252.B * 0.114 > 0.36 then
                v253 = Color3_fromRGB_ret12;
            else
                v253 = Color3_fromRGB_ret;
            end;

            local Frame22 = Instance.new("Frame");
            Frame22.Name = "ResBadge";
            Frame22.BackgroundTransparency = 1;
            Frame22.BorderSizePixel = 0;
            Frame22.ZIndex = 10;
            Frame22.Parent = Frame21;
            Frame22.BackgroundTransparency = 0;
            Frame22.BackgroundColor3 = v252;
            local UICorner9 = Instance.new("UICorner");
            UICorner9.CornerRadius = UDim.new(0, 4);
            UICorner9.Parent = Frame22;
            Frame22.AnchorPoint = Vector2.new(1, 0.5);
            Frame22.Position = UDim2.new(1, 0, 0.5, 0);
            Frame22.Size = UDim2.new(0.45, 0, 0, 18);
            local TextLabel9 = Instance.new("TextLabel");
            TextLabel9.Name = "L";
            TextLabel9.BackgroundTransparency = 1;
            TextLabel9.FontFace = FONT;
            TextLabel9.Text = v251;
            TextLabel9.TextSize = 9;
            TextLabel9.TextColor3 = v253;
            TextLabel9.TextStrokeTransparency = 1;
            TextLabel9.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel9.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel9.ZIndex = 11;
            TextLabel9.Parent = Frame22;
            TextLabel9.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel9.Position = UDim2.fromOffset(4, 0);
            TextLabel9.Size = UDim2.new(1, -8, 1, 0);
            TextLabel9.TextTruncate = Enum.TextTruncate.AtEnd;
            local Frame23 = Instance.new("Frame");
            Frame23.Name = "PetRow";
            Frame23.BackgroundTransparency = 1;
            Frame23.BorderSizePixel = 0;
            Frame23.ZIndex = 10;
            Frame23.Parent = Frame20;
            Frame23.LayoutOrder = 2;
            Frame23.Size = UDim2.new(1, 0, 0, 18);
            drawElemIcon(Frame23, v221, 16, 11).Position = UDim2.fromOffset(0, 1);
            local TextLabel10 = Instance.new("TextLabel");
            TextLabel10.Name = "Plus";
            TextLabel10.BackgroundTransparency = 1;
            TextLabel10.FontFace = FONT_SEMI;
            TextLabel10.Text = "+";
            TextLabel10.TextSize = 11;
            TextLabel10.TextColor3 = Color3_fromRGB_ret2;
            TextLabel10.TextStrokeTransparency = 1;
            TextLabel10.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel10.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel10.ZIndex = 11;
            TextLabel10.Parent = Frame23;
            TextLabel10.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel10.Position = UDim2.fromOffset(18, 0);
            TextLabel10.Size = UDim2.fromOffset(10, 18);
            drawElemIcon(Frame23, v247, 16, 11).Position = UDim2.fromOffset(30, 1);
            local v254 = tostring(activePet.name or "Battle Pet");
            local v255 = tonumber(activePet.level);
            local v256;

            if typeof(activePet.rarity) == "string" and activePet.rarity ~= "" then
                v256 = activePet.rarity;
            else
                v256 = nil;
            end;

            if v255 and v255 > 0 then
                v254 = v254 .. string.format(" · Lv.%d", (math.floor(v255)));
            end;

            if v256 then
                v254 = v254 .. " · " .. v256;
            end;

            local TextLabel11 = Instance.new("TextLabel");
            TextLabel11.Name = "PetInfo";
            TextLabel11.BackgroundTransparency = 1;
            TextLabel11.FontFace = FONT_SEMI;
            TextLabel11.Text = v254;
            TextLabel11.TextSize = 11;
            TextLabel11.TextColor3 = Color3_fromRGB_ret;
            TextLabel11.TextStrokeTransparency = 1;
            TextLabel11.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel11.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel11.ZIndex = 11;
            TextLabel11.Parent = Frame23;
            TextLabel11.Position = UDim2.fromOffset(52, 0);
            TextLabel11.Size = UDim2.new(1, -54, 1, 0);
            TextLabel11.TextTruncate = Enum.TextTruncate.AtEnd;
            local v257;

            if v248 and (typeof(v248.desc) == "string" and v248.desc ~= "") then
                v257 = string.format("%s: %s", tostring(v248.name or "Resonance"), v248.desc);
            else
                v257 = string.format("Auto-strikes every 4.2s with %s. Press [E] Skill & [T] Pet Burst at 100%% charge.", elementVisual(v247).name);
            end;

            local TextLabel12 = Instance.new("TextLabel");
            TextLabel12.Name = "Desc";
            TextLabel12.BackgroundTransparency = 1;
            TextLabel12.FontFace = FONT_MEDIUM;
            TextLabel12.Text = v257;
            TextLabel12.TextSize = 10;
            TextLabel12.TextColor3 = Color3_fromRGB_ret2;
            TextLabel12.TextStrokeTransparency = 1;
            TextLabel12.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel12.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel12.ZIndex = 10;
            TextLabel12.Parent = Frame20;
            TextLabel12.LayoutOrder = 3;
            TextLabel12.TextWrapped = true;
            TextLabel12.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel12.Size = UDim2.new(1, 0, 0, 0);
            TextLabel12.AutomaticSize = Enum.AutomaticSize.Y;
        else
            local Frame22 = Instance.new("Frame");
            Frame22.Name = "SoloBadge";
            Frame22.BackgroundTransparency = 1;
            Frame22.BorderSizePixel = 0;
            Frame22.ZIndex = 10;
            Frame22.Parent = Frame21;
            Frame22.BackgroundTransparency = 0;
            Frame22.BackgroundColor3 = Color3_fromRGB_ret4;
            local UICorner9 = Instance.new("UICorner");
            UICorner9.CornerRadius = UDim.new(0, 4);
            UICorner9.Parent = Frame22;
            Frame22.AnchorPoint = Vector2.new(1, 0.5);
            Frame22.Position = UDim2.new(1, 0, 0.5, 0);
            Frame22.Size = UDim2.fromOffset(54, 18);
            local TextLabel9 = Instance.new("TextLabel");
            TextLabel9.Name = "L";
            TextLabel9.BackgroundTransparency = 1;
            TextLabel9.FontFace = FONT_SEMI;
            TextLabel9.Text = "SOLO";
            TextLabel9.TextSize = 9;
            TextLabel9.TextColor3 = Color3_fromRGB_ret2;
            TextLabel9.TextStrokeTransparency = 1;
            TextLabel9.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel9.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel9.ZIndex = 11;
            TextLabel9.Parent = Frame22;
            TextLabel9.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel9.Size = UDim2.fromScale(1, 1);
            local TextLabel10 = Instance.new("TextLabel");
            TextLabel10.Name = "Tip";
            TextLabel10.BackgroundTransparency = 1;
            TextLabel10.FontFace = FONT_MEDIUM;
            TextLabel10.Text = "Leash a Battle Pet (Pets -> Walk With Me) to activate Elemental Resonance!";
            TextLabel10.TextSize = 10;
            TextLabel10.TextColor3 = Color3_fromRGB_ret2;
            TextLabel10.TextStrokeTransparency = 1;
            TextLabel10.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel10.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel10.ZIndex = 10;
            TextLabel10.Parent = Frame20;
            TextLabel10.LayoutOrder = 2;
            TextLabel10.TextWrapped = true;
            TextLabel10.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel10.Size = UDim2.new(1, 0, 0, 0);
            TextLabel10.AutomaticSize = Enum.AutomaticSize.Y;
        end;

        if v197 then
            local Frame22 = Instance.new("Frame");
            Frame22.Name = "LockFoot";
            Frame22.BackgroundTransparency = 1;
            Frame22.BorderSizePixel = 0;
            Frame22.ZIndex = 8;
            Frame22.Parent = v148;
            Frame22.BackgroundTransparency = 0;
            Frame22.BackgroundColor3 = Color3_fromRGB_ret4;
            local UICorner9 = Instance.new("UICorner");
            UICorner9.CornerRadius = UDim.new(0, 6);
            UICorner9.Parent = Frame22;
            Frame22.AnchorPoint = Vector2.new(0, 1);
            Frame22.Position = UDim2.new(0, 12, 1, -6);
            Frame22.Size = UDim2.new(1, -24, 0, 44);
            local UIStroke4 = Instance.new("UIStroke");
            UIStroke4.Color = Color3_fromRGB_ret13;
            UIStroke4.Thickness = 1.2;
            UIStroke4.Transparency = 0.3;
            UIStroke4.Parent = Frame22;
            local string_format_ret2 = string.format("Unequip %s from %s to change weapon.", v112 or "weapon", string.upper(u111));
            local TextLabel9 = Instance.new("TextLabel");
            TextLabel9.Name = "L";
            TextLabel9.BackgroundTransparency = 1;
            TextLabel9.FontFace = FONT_MEDIUM;
            TextLabel9.Text = string_format_ret2;
            TextLabel9.TextSize = 11;
            TextLabel9.TextColor3 = Color3_fromRGB_ret13;
            TextLabel9.TextStrokeTransparency = 1;
            TextLabel9.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel9.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel9.ZIndex = 9;
            TextLabel9.Parent = Frame22;
            TextLabel9.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel9.TextWrapped = true;
            TextLabel9.Position = UDim2.fromOffset(8, 0);
            TextLabel9.Size = UDim2.new(1, -16, 1, 0);
        elseif v224 then
            if v227 then
                local Color3_fromRGB_ret17 = Color3.fromRGB(22, 82, 66);
                local Frame22 = Instance.new("Frame");
                Frame22.Name = "EqFoot";
                Frame22.BackgroundTransparency = 1;
                Frame22.BorderSizePixel = 0;
                Frame22.ZIndex = 8;
                Frame22.Parent = v148;
                Frame22.BackgroundTransparency = 0;
                Frame22.BackgroundColor3 = Color3_fromRGB_ret17;
                local UICorner9 = Instance.new("UICorner");
                UICorner9.CornerRadius = UDim.new(0, 6);
                UICorner9.Parent = Frame22;
                Frame22.AnchorPoint = Vector2.new(0, 1);
                Frame22.Position = UDim2.new(0, 12, 1, -6);
                Frame22.Size = UDim2.new(1, -24, 0, 44);
                local UIStroke4 = Instance.new("UIStroke");
                UIStroke4.Color = Color3_fromRGB_ret14;
                UIStroke4.Thickness = 1.4;
                UIStroke4.Parent = Frame22;
                local TextLabel9 = Instance.new("TextLabel");
                TextLabel9.Name = "E";
                TextLabel9.BackgroundTransparency = 1;
                TextLabel9.FontFace = FONT_SEMI;
                TextLabel9.Text = "Equipped for Dungeons ✓";
                TextLabel9.TextSize = 12;
                TextLabel9.TextColor3 = Color3_fromRGB_ret14;
                TextLabel9.TextStrokeTransparency = 1;
                TextLabel9.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel9.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel9.ZIndex = 9;
                TextLabel9.Parent = Frame22;
                TextLabel9.TextXAlignment = Enum.TextXAlignment.Center;
                TextLabel9.Size = UDim2.fromScale(1, 1);
            else
                local v258;

                if v219.kind == "firefly" then
                    v258 = v226 and v198 and "Active via Auto · Pin Blade" or "Use Blade with Firefly";
                else
                    v258 = v226 and v198 and "Active via Auto · Pin Weapon" or "Equip " .. v219.name;
                end;

                local function u259() -- Line: 1393
                    -- upvalues: remote (copy), u116 (ref)
                    remote:FireServer("setWeapon", u116);
                end;

                local u260, v261 = GameConsole.PixelButton(v148, "EquipBtn", Color3_fromRGB_ret11);
                u260.Selectable = true;
                u260.ZIndex = 9;
                v261.ZIndex = 10;
                v261.Text = v258;
                v261.FontFace = InventoryChrome.FONT;
                u260.Activated:Connect(function() -- Line: 151
                    -- upvalues: u260 (copy), GameAudio (ref), u259 (copy)
                    if not u260.Interactable then
                        return;
                    end;

                    GameAudio.Play("Click");
                    u259();
                end);
                u260.AnchorPoint = Vector2.new(0, 1);
                u260.Position = UDim2.new(0, 12, 1, -6);
                u260.Size = UDim2.new(1, -24, 0, 44);
                v261.TextSize = 12;
            end;
        else
            local Frame22 = Instance.new("Frame");
            Frame22.Name = "LockFoot";
            Frame22.BackgroundTransparency = 1;
            Frame22.BorderSizePixel = 0;
            Frame22.ZIndex = 8;
            Frame22.Parent = v148;
            Frame22.BackgroundTransparency = 0;
            Frame22.BackgroundColor3 = Color3_fromRGB_ret4;
            local UICorner9 = Instance.new("UICorner");
            UICorner9.CornerRadius = UDim.new(0, 6);
            UICorner9.Parent = Frame22;
            Frame22.AnchorPoint = Vector2.new(0, 1);
            Frame22.Position = UDim2.new(0, 12, 1, -6);
            Frame22.Size = UDim2.new(1, -24, 0, 44);
            local string_format_ret2 = string.format("Obtain %s (%s) to unlock.", v219.name, v219.source);
            local TextLabel9 = Instance.new("TextLabel");
            TextLabel9.Name = "L";
            TextLabel9.BackgroundTransparency = 1;
            TextLabel9.FontFace = FONT_MEDIUM;
            TextLabel9.Text = string_format_ret2;
            TextLabel9.TextSize = 11;
            TextLabel9.TextColor3 = Color3_fromRGB_ret2;
            TextLabel9.TextStrokeTransparency = 1;
            TextLabel9.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel9.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel9.ZIndex = 9;
            TextLabel9.Parent = Frame22;
            TextLabel9.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel9.TextWrapped = true;
            TextLabel9.Position = UDim2.fromOffset(8, 0);
            TextLabel9.Size = UDim2.new(1, -16, 1, 0);
        end;
    else
        local v262 = DungeonGearConfig.SLOTS[u117];
        local UIStroke3 = Instance.new("UIStroke");
        UIStroke3.Color = v262.accent;
        UIStroke3.Thickness = 1.5;
        UIStroke3.Transparency = 0.25;
        UIStroke3.Parent = v148;
        local v263 = u108[u117] or 0;
        local v264;

        if v263 > 0 then
            v264 = DungeonGearConfig.GearOf(u117, v263);
        else
            v264 = nil;
        end;

        local v265 = v109[u117] or {};
        local v266 = {};

        for _, v in ipairs(v265) do
            v266[v] = true;
        end;

        local Frame13 = Instance.new("Frame");
        Frame13.Name = "GearHead";
        Frame13.BackgroundTransparency = 1;
        Frame13.BorderSizePixel = 0;
        Frame13.ZIndex = 7;
        Frame13.Parent = v148;
        Frame13.Position = UDim2.fromOffset(10, 4);
        Frame13.Size = UDim2.new(1, -20, 0, 44);
        local string_format_ret2 = string.format("%s · %s", v262.shortLabel, v262.partName);
        local TextLabel4 = Instance.new("TextLabel");
        TextLabel4.Name = "T";
        TextLabel4.BackgroundTransparency = 1;
        TextLabel4.FontFace = FONT;
        TextLabel4.Text = string_format_ret2;
        TextLabel4.TextSize = 12;
        TextLabel4.TextColor3 = Color3_fromRGB_ret;
        TextLabel4.TextStrokeTransparency = 1;
        TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel4.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel4.ZIndex = 8;
        TextLabel4.Parent = Frame13;
        TextLabel4.Size = UDim2.new(1, -168, 1, 0);
        TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
        local v267 = state.filter ~= "catalog";
        local string_format_ret3 = string.format("Owned (%d)", #v265);
        local v268;

        if v267 then
            v268 = Color3_fromRGB_ret8;
        else
            v268 = Color3_fromRGB_ret4;
        end;

        local function u269() -- Line: 1424
            -- upvalues: state (copy), u96 (copy)
            state.filter = "owned";
            u96.onRerender();
        end;

        local u270, v271 = GameConsole.PixelButton(Frame13, "FilterOwned", v268);
        u270.Selectable = true;
        u270.ZIndex = 8;
        v271.ZIndex = 9;
        v271.Text = string_format_ret3;
        v271.FontFace = InventoryChrome.FONT;
        u270.Activated:Connect(function() -- Line: 151
            -- upvalues: u270 (copy), GameAudio (ref), u269 (copy)
            if not u270.Interactable then
                return;
            end;

            GameAudio.Play("Click");
            u269();
        end);
        u270.AnchorPoint = Vector2.new(1, 0);
        u270.Position = UDim2.new(1, -82, 0, 0);
        u270.Size = UDim2.fromOffset(78, 44);
        v271.TextSize = 10;
        local v272;

        if v267 then
            v272 = Color3_fromRGB_ret4;
        else
            v272 = Color3_fromRGB_ret8;
        end;

        local function u273() -- Line: 1433
            -- upvalues: state (copy), u96 (copy)
            state.filter = "catalog";
            u96.onRerender();
        end;

        local u274, v275 = GameConsole.PixelButton(Frame13, "FilterCat", v272);
        u274.Selectable = true;
        u274.ZIndex = 8;
        v275.ZIndex = 9;
        v275.Text = "Catalog";
        v275.FontFace = InventoryChrome.FONT;
        u274.Activated:Connect(function() -- Line: 151
            -- upvalues: u274 (copy), GameAudio (ref), u273 (copy)
            if not u274.Interactable then
                return;
            end;

            GameAudio.Play("Click");
            u273();
        end);
        u274.AnchorPoint = Vector2.new(1, 0);
        u274.Position = UDim2.fromScale(1, 0);
        u274.Size = UDim2.fromOffset(78, 44);
        v275.TextSize = 10;
        local Frame14 = Instance.new("Frame");
        Frame14.Name = "EquippedCard";
        Frame14.BackgroundTransparency = 1;
        Frame14.BorderSizePixel = 0;
        Frame14.ZIndex = 7;
        Frame14.Parent = v148;
        Frame14.BackgroundTransparency = 0;
        Frame14.BackgroundColor3 = Color3_fromRGB_ret4;
        local UICorner5 = Instance.new("UICorner");
        UICorner5.CornerRadius = UDim.new(0, 6);
        UICorner5.Parent = Frame14;
        Frame14.Position = UDim2.fromOffset(10, 52);
        Frame14.Size = UDim2.new(1, -20, 0, 60);

        if v264 then
            local UIStroke4 = Instance.new("UIStroke");
            UIStroke4.Color = Color3_fromRGB_ret14;
            UIStroke4.Thickness = 1.2;
            UIStroke4.Transparency = 0.25;
            UIStroke4.Parent = Frame14;
            local Frame15 = Instance.new("Frame");
            Frame15.Name = "Ic";
            Frame15.BackgroundTransparency = 1;
            Frame15.BorderSizePixel = 0;
            Frame15.ZIndex = 8;
            Frame15.Parent = Frame14;
            Frame15.BackgroundTransparency = 0;
            Frame15.BackgroundColor3 = Color3_fromRGB_ret3;
            local UICorner6 = Instance.new("UICorner");
            UICorner6.CornerRadius = UDim.new(0, 5);
            UICorner6.Parent = Frame15;
            Frame15.Position = UDim2.fromOffset(8, 10);
            Frame15.Size = UDim2.fromOffset(40, 40);
            u96.drawAtlasIcon(Frame15, v264.id, 32, 9);
            local v276 = select(1, DungeonConfig.IntegratedWeaponOfItem(v264.id));
            local v277;

            if v276 then
                v277 = v264.name .. "  [WEAPON]";
            else
                v277 = v264.name;
            end;

            local v278;

            if v276 then
                v278 = Color3_fromRGB_ret13;
            else
                v278 = Color3_fromRGB_ret;
            end;

            local TextLabel5 = Instance.new("TextLabel");
            TextLabel5.Name = "N";
            TextLabel5.BackgroundTransparency = 1;
            TextLabel5.FontFace = FONT_SEMI;
            TextLabel5.Text = v277;
            TextLabel5.TextSize = 12;
            TextLabel5.TextColor3 = v278;
            TextLabel5.TextStrokeTransparency = 1;
            TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel5.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel5.ZIndex = 8;
            TextLabel5.Parent = Frame14;
            TextLabel5.Position = UDim2.fromOffset(56, 8);
            TextLabel5.Size = UDim2.new(1, -144, 0, 18);
            TextLabel5.TextTruncate = Enum.TextTruncate.AtEnd;
            local v279;

            if v276 then
                v279 = "Active Dungeon Weapon · Locks WEAPON · " .. statSummaryString(v264);
            else
                v279 = statSummaryString(v264);
            end;

            local v280;

            if v276 then
                v280 = Color3_fromRGB_ret13;
            else
                v280 = Color3_fromRGB_ret14;
            end;

            local TextLabel6 = Instance.new("TextLabel");
            TextLabel6.Name = "S";
            TextLabel6.BackgroundTransparency = 1;
            TextLabel6.FontFace = FONT_MEDIUM;
            TextLabel6.Text = v279;
            TextLabel6.TextSize = 10;
            TextLabel6.TextColor3 = v280;
            TextLabel6.TextStrokeTransparency = 1;
            TextLabel6.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel6.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel6.ZIndex = 8;
            TextLabel6.Parent = Frame14;
            TextLabel6.Position = UDim2.fromOffset(56, 28);
            TextLabel6.Size = UDim2.new(1, -144, 0, 26);
            TextLabel6.TextWrapped = true;
            TextLabel6.TextYAlignment = Enum.TextYAlignment.Top;
            local Color3_fromRGB_ret17 = Color3.fromRGB(140, 62, 58);

            local function u281() -- Line: 1474
                -- upvalues: remote (copy), u117 (copy)
                remote:FireServer("setGear", u117, 0);
            end;

            local u282, v283 = GameConsole.PixelButton(Frame14, "Unequip", Color3_fromRGB_ret17);
            u282.Selectable = true;
            u282.ZIndex = 9;
            v283.ZIndex = 10;
            v283.Text = "Unequip";
            v283.FontFace = InventoryChrome.FONT;
            u282.Activated:Connect(function() -- Line: 151
                -- upvalues: u282 (copy), GameAudio (ref), u281 (copy)
                if not u282.Interactable then
                    return;
                end;

                GameAudio.Play("Click");
                u281();
            end);
            u282.AnchorPoint = Vector2.new(1, 0.5);
            u282.Position = UDim2.new(1, -8, 0.5, 0);
            u282.Size = UDim2.fromOffset(74, 44);
            v283.TextSize = 11;
        else
            local string_format_ret4 = string.format("Empty %s slot. Pick an item below.", v262.label);
            local TextLabel5 = Instance.new("TextLabel");
            TextLabel5.Name = "None";
            TextLabel5.BackgroundTransparency = 1;
            TextLabel5.FontFace = FONT_MEDIUM;
            TextLabel5.Text = string_format_ret4;
            TextLabel5.TextSize = 11;
            TextLabel5.TextColor3 = Color3_fromRGB_ret2;
            TextLabel5.TextStrokeTransparency = 1;
            TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel5.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel5.ZIndex = 8;
            TextLabel5.Parent = Frame14;
            TextLabel5.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel5.Position = UDim2.fromOffset(10, 0);
            TextLabel5.Size = UDim2.new(1, -20, 1, 0);
        end;

        local Frame15 = Instance.new("Frame");
        Frame15.Name = "GearListWell";
        Frame15.BackgroundTransparency = 1;
        Frame15.BorderSizePixel = 0;
        Frame15.ZIndex = 7;
        Frame15.Parent = v148;
        Frame15.BackgroundTransparency = 0;
        Frame15.BackgroundColor3 = Color3_fromRGB_ret4;
        local UICorner6 = Instance.new("UICorner");
        UICorner6.CornerRadius = UDim.new(0, 6);
        UICorner6.Parent = Frame15;
        Frame15.Position = UDim2.fromOffset(10, 118);
        Frame15.Size = UDim2.new(1, -20, 1, -124);
        local ScrollingFrame = Instance.new("ScrollingFrame");
        ScrollingFrame.Name = "GearScroll";
        ScrollingFrame.BackgroundTransparency = 1;
        ScrollingFrame.BorderSizePixel = 0;
        ScrollingFrame.Size = UDim2.fromScale(1, 1);
        ScrollingFrame.ScrollBarThickness = 4;
        ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y;
        ScrollingFrame.CanvasSize = UDim2.fromOffset(0, 0);
        ScrollingFrame.ZIndex = 8;
        ScrollingFrame.Parent = Frame15;
        local UIListLayout = Instance.new("UIListLayout");
        UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
        UIListLayout.Padding = UDim.new(0, 5);
        UIListLayout.Parent = ScrollingFrame;
        local UIPadding = Instance.new("UIPadding");
        UIPadding.PaddingTop = UDim.new(0, 6);
        UIPadding.PaddingBottom = UDim.new(0, 6);
        UIPadding.PaddingLeft = UDim.new(0, 6);
        UIPadding.PaddingRight = UDim.new(0, 8);
        UIPadding.Parent = ScrollingFrame;
        local v284 = {};

        if v267 then
            for _, v in ipairs(v265) do
                local v285 = DungeonGearConfig.GearOf(u117, v);

                if v285 then
                    table.insert(v284, {
                        owned = true,
                        def = v285
                    });
                end;
            end;
        else
            for _, v in ipairs(DungeonGearConfig.CatalogForSlot(u117)) do
                table.insert(v284, {
                    def = v,
                    owned = v266[v.id] == true
                });
            end;
        end;

        if #v284 == 0 then
            local v286 = not v267 and "No catalog entries." or string.format("No owned %s gear in backpack yet. Check Catalog for drops!", v262.label);
            local TextLabel5 = Instance.new("TextLabel");
            TextLabel5.Name = "Empty";
            TextLabel5.BackgroundTransparency = 1;
            TextLabel5.FontFace = FONT_MEDIUM;
            TextLabel5.Text = v286;
            TextLabel5.TextSize = 11;
            TextLabel5.TextColor3 = Color3_fromRGB_ret2;
            TextLabel5.TextStrokeTransparency = 1;
            TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel5.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel5.ZIndex = 9;
            TextLabel5.Parent = ScrollingFrame;
            TextLabel5.TextWrapped = true;
            TextLabel5.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel5.Size = UDim2.new(1, -10, 0, 48);
        else
            for i, v in ipairs(v284) do
                local def = v.def;
                local v287 = v263 == def.id;
                local v288 = "G_" .. def.id;
                local v289;

                if v287 then
                    v289 = Color3.fromRGB(22, 82, 66);
                else
                    v289 = Color3_fromRGB_ret3;
                end;

                local Frame16 = Instance.new("Frame");
                Frame16.Name = v288;
                Frame16.BackgroundTransparency = 1;
                Frame16.BorderSizePixel = 0;
                Frame16.ZIndex = 8;
                Frame16.Parent = ScrollingFrame;
                Frame16.BackgroundTransparency = 0;
                Frame16.BackgroundColor3 = v289;
                local UICorner7 = Instance.new("UICorner");
                UICorner7.CornerRadius = UDim.new(0, 6);
                UICorner7.Parent = Frame16;
                Frame16.LayoutOrder = i;
                Frame16.Size = UDim2.new(1, 0, 0, 64);

                if not v.owned then
                    Frame16.BackgroundTransparency = 0.25;
                end;

                local UIStroke4 = Instance.new("UIStroke");
                local v290;

                if v287 then
                    v290 = Color3_fromRGB_ret14;
                elseif def.curated then
                    v290 = def.accent;
                else
                    v290 = Color3.fromRGB(54, 102, 126);
                end;

                UIStroke4.Color = v290;
                UIStroke4.Thickness = v287 and 1.6 or 1;
                UIStroke4.Transparency = (v287 or v.owned) and 0.2 or 0.55;
                UIStroke4.Parent = Frame16;
                local Frame17 = Instance.new("Frame");
                Frame17.Name = "Ic";
                Frame17.BackgroundTransparency = 1;
                Frame17.BorderSizePixel = 0;
                Frame17.ZIndex = 9;
                Frame17.Parent = Frame16;
                Frame17.BackgroundTransparency = 0;
                Frame17.BackgroundColor3 = Color3_fromRGB_ret4;
                local UICorner8 = Instance.new("UICorner");
                UICorner8.CornerRadius = UDim.new(0, 5);
                UICorner8.Parent = Frame17;
                Frame17.Position = UDim2.fromOffset(6, 13);
                Frame17.Size = UDim2.fromOffset(38, 38);
                u96.drawAtlasIcon(Frame17, def.id, 30, 10);
                local v291 = select(1, DungeonConfig.IntegratedWeaponOfItem(def.id));
                local v292;

                if v291 then
                    v292 = def.name .. "  [WEAPON]";
                else
                    v292 = def.name;
                end;

                local v293;

                if v291 and v.owned then
                    v293 = Color3_fromRGB_ret13;
                elseif v.owned then
                    v293 = Color3_fromRGB_ret;
                else
                    v293 = Color3_fromRGB_ret2;
                end;

                local v294 = statSummaryString(def) .. (v267 and "" or " · " .. def.source);
                local TextLabel5 = Instance.new("TextLabel");
                TextLabel5.Name = "N";
                TextLabel5.BackgroundTransparency = 1;
                TextLabel5.FontFace = FONT_SEMI;
                TextLabel5.Text = v292;
                TextLabel5.TextSize = 11;
                TextLabel5.TextColor3 = v293;
                TextLabel5.TextStrokeTransparency = 1;
                TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel5.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel5.ZIndex = 9;
                TextLabel5.Parent = Frame16;
                TextLabel5.Position = UDim2.fromOffset(50, 7);
                TextLabel5.Size = UDim2.new(1, -134, 0, 18);
                TextLabel5.TextTruncate = Enum.TextTruncate.AtEnd;
                local v295;

                if v.owned then
                    v295 = def.accent;
                else
                    v295 = Color3_fromRGB_ret2;
                end;

                local TextLabel6 = Instance.new("TextLabel");
                TextLabel6.Name = "S";
                TextLabel6.BackgroundTransparency = 1;
                TextLabel6.FontFace = FONT_MEDIUM;
                TextLabel6.Text = v294;
                TextLabel6.TextSize = 10;
                TextLabel6.TextColor3 = v295;
                TextLabel6.TextStrokeTransparency = 1;
                TextLabel6.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel6.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel6.ZIndex = 9;
                TextLabel6.Parent = Frame16;
                TextLabel6.Position = UDim2.fromOffset(50, 27);
                TextLabel6.Size = UDim2.new(1, -134, 0, 30);
                TextLabel6.TextWrapped = true;
                TextLabel6.TextYAlignment = Enum.TextYAlignment.Top;

                if v287 then
                    local TextLabel7 = Instance.new("TextLabel");
                    TextLabel7.Name = "Eq";
                    TextLabel7.BackgroundTransparency = 1;
                    TextLabel7.FontFace = FONT_SEMI;
                    TextLabel7.Text = "EQUIPPED";
                    TextLabel7.TextSize = 10;
                    TextLabel7.TextColor3 = Color3_fromRGB_ret14;
                    TextLabel7.TextStrokeTransparency = 1;
                    TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
                    TextLabel7.TextYAlignment = Enum.TextYAlignment.Center;
                    TextLabel7.ZIndex = 10;
                    TextLabel7.Parent = Frame16;
                    TextLabel7.AnchorPoint = Vector2.new(1, 0.5);
                    TextLabel7.Position = UDim2.new(1, -8, 0.5, 0);
                    TextLabel7.Size = UDim2.fromOffset(72, 24);
                    TextLabel7.TextXAlignment = Enum.TextXAlignment.Center;
                elseif v.owned then
                    local function u296() -- Line: 1573
                        -- upvalues: remote (copy), u117 (copy), def (copy)
                        remote:FireServer("setGear", u117, def.id);
                    end;

                    local u297, v298 = GameConsole.PixelButton(Frame16, "Equip", Color3_fromRGB_ret8);
                    u297.Selectable = true;
                    u297.ZIndex = 10;
                    v298.ZIndex = 11;
                    v298.Text = "Equip";
                    v298.FontFace = InventoryChrome.FONT;
                    u297.Activated:Connect(function() -- Line: 151
                        -- upvalues: u297 (copy), GameAudio (ref), u296 (copy)
                        if not u297.Interactable then
                            return;
                        end;

                        GameAudio.Play("Click");
                        u296();
                    end);
                    u297.AnchorPoint = Vector2.new(1, 0.5);
                    u297.Position = UDim2.new(1, -8, 0.5, 0);
                    u297.Size = UDim2.fromOffset(72, 44);
                    v298.TextSize = 11;
                else
                    local Color3_fromRGB_ret17 = Color3.fromRGB(130, 162, 178);
                    local TextLabel7 = Instance.new("TextLabel");
                    TextLabel7.Name = "Lock";
                    TextLabel7.BackgroundTransparency = 1;
                    TextLabel7.FontFace = FONT_SEMI;
                    TextLabel7.Text = "LOCKED";
                    TextLabel7.TextSize = 10;
                    TextLabel7.TextColor3 = Color3_fromRGB_ret17;
                    TextLabel7.TextStrokeTransparency = 1;
                    TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
                    TextLabel7.TextYAlignment = Enum.TextYAlignment.Center;
                    TextLabel7.ZIndex = 10;
                    TextLabel7.Parent = Frame16;
                    TextLabel7.AnchorPoint = Vector2.new(1, 0.5);
                    TextLabel7.Position = UDim2.new(1, -8, 0.5, 0);
                    TextLabel7.Size = UDim2.fromOffset(72, 24);
                    TextLabel7.TextXAlignment = Enum.TextXAlignment.Center;
                end;
            end;
        end;
    end;
end;

return v1;